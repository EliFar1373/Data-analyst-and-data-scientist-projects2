import streamlit as st
import pandas as pd
import numpy as np
from sqlalchemy import create_engine
from sklearn.model_selection import train_test_split, StratifiedKFold, cross_val_score
from sklearn.preprocessing import LabelEncoder, StandardScaler
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import confusion_matrix, accuracy_score, roc_auc_score
import seaborn as sns
import matplotlib.pyplot as plt

st.title("📌 Loan Default Prediction App")
st.write("Upload data → Clean → Train Model → Evaluate")

# ---------------------------------------
# UPLOAD CSV
# ---------------------------------------
file = st.file_uploader("Upload Loan CSV File", type=["csv"])

if file:
    data = pd.read_csv(file)
    st.write("### Data Preview", data.head())

    # ---------------------------
    # Preprocessing
    # ---------------------------
    st.write("### Running Cleaning + Preprocessing...")

    data = data.rename(columns={'co-applicant_credit_type': 'Applicant_credit_type'})

    # Fill numeric grouped medians
    data['rate_of_interest'] = (data.groupby('loan_type')['rate_of_interest'].transform(lambda x: x.fillna(x.median())))
    data['dtir1']=(data.groupby('Credit_Worthiness')['dtir1'].transform(lambda x:x.fillna(x.median())))

    data['property_value']=(data.groupby(['Region'])['property_value'].transform(lambda x:x.fillna(x.median())))
    data['income']=data['income'].transform(lambda x:x.fillna(x.median()))

    data['LTV'] = (data.groupby(['loan_amount', 'property_value'])['LTV'].transform(lambda x: x.fillna(x.median())))
                                                                        
    data['Upfront_charges']=(data.groupby(['loan_type','loan_amount'])['Upfront_charges'].transform(lambda x:x.fillna(x.median())))
    data['Interest_rate_spread']=(data.groupby(['Credit_Score','loan_type'])['Interest_rate_spread'].transform(lambda x:x.fillna(x.median())))

    data['LTV'] = data['LTV'].fillna(data['LTV'].median())
    data['Upfront_charges']=data['Upfront_charges'].fillna(data['Upfront_charges'].median())
    data['term']=data['term'].fillna(data['term'].median())

   
    age_map = {
    '18-24': 21,
    '25-34': 29,
    '35-44': 39,
    '45-54': 49,
    '55-64': 59,
    '65+': 70
    }

    # Map the strings to numbers
    data['age'] = data['age'].map(age_map)

    # Now fill missing values with median and convert to int
    data['age'] = data['age'].fillna(data['age'].median()).astype(int)



    # Fill categorical
    cat_cols = ['loan_limit','approv_in_adv','loan_purpose','Neg_ammortization','submission_of_application']
    for col in cat_cols:
        data[col] = data[col].fillna(data[col].mode()[0])

    # Encode
    cat_cols2 = data.select_dtypes(include='object').columns
    encoder = LabelEncoder()
    for col in cat_cols2:
        data[col] = encoder.fit_transform(data[col].astype(str))
    
    st.write("### Data after preprocessing:", data.head())

    # ---------------------------
    # Feature Selection
    # ---------------------------
    from sklearn.feature_selection import SelectKBest, f_classif

    X = data.drop(['Status','ID'], axis=1)
    Y = data['Status']

    selector = SelectKBest(f_classif, k=6)
    X_selected = selector.fit_transform(X, Y)
    selected_features = X.columns[selector.get_support()]

    st.write("### Selected Top Features:", selected_features.tolist())

    # ---------------------------
    # Train Test Split
    # ---------------------------
    X_train, X_test, Y_train, Y_test = train_test_split(
        X_selected, Y, test_size=0.2, random_state=42, stratify=Y
    )

    scaler = StandardScaler()
    X_train = scaler.fit_transform(X_train)
    X_test = scaler.transform(X_test)

    # ---------------------------
    # Model Training
    # ---------------------------
    model = LogisticRegression()
    model.fit(X_train, Y_train)
    ypred = model.predict(X_test)
    yprob = model.predict_proba(X_test)[:,1]

    # ---------------------------
    # Metrics
    # ---------------------------
    st.write("### Accuracy:", accuracy_score(Y_test, ypred))
    st.write("### ROC-AUC:", roc_auc_score(Y_test, yprob))

    # Confusion Matrix
    cm = confusion_matrix(Y_test, ypred)
    fig, ax = plt.subplots()
    sns.heatmap(cm, annot=True, cmap="Blues", fmt="d")
    st.pyplot(fig)

    # ---------------------------
    # K-Fold CV
    # ---------------------------
    kf = StratifiedKFold(n_splits=5, shuffle=True, random_state=42)
    scores = cross_val_score(model, X_train, Y_train, cv=kf, scoring='accuracy')

    st.write("### K-Fold Accuracy:", scores)
    st.write("Mean:", scores.mean())
    st.write("Std:", scores.std())
