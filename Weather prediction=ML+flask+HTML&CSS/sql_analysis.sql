create database DataScience;
use DataScience;
CREATE TABLE Weather (
    WeatherID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(50),
    Temperature_C DOUBLE,
    FeelsLike_C DOUBLE,
    Humidity DOUBLE,
    WindSpeed_kph DOUBLE,
    CloudCover INT,
    Pressure_mb DOUBLE,
    UVIndex INT,
    Visibility_km INT,
    LocationIndex INT
);

select count(*) from weather where Location="Hong Kong";
select * from weather where Location="Hong Kong";


select Location, avg(Temperature_C) as AvgTemp
from weather
group by Location ;


 






