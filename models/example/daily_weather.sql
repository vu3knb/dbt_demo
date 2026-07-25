WITH daily_weather AS
(

   SELECT  date(time)  as daily_weather
        , weather
        , temp
        , pressure
        , humidity
        , clouds
    FROM   {{ source('demo', 'weather') }} LIMIT 100


),
daily_weather_Agg as
(
     
     SELECT daily_weather 
          , weather
         -- , COUNT(weather)
          --, row_number() OVER ( PARTITION BY daily_weather ORDER BY  COUNT(weather) DESC ) AS RN
        , round(avg(temp) ,2)as avg_temp
        , round(avg(pressure),2) as avg_pressure
        , round(avg(humidity),2) as avg_humidity
        , round(avg(clouds),2)     as avg_clouds      
     FROM daily_weather
     GROUP by daily_weather , weather
     QUALIFY row_number() OVER ( PARTITION BY daily_weather ORDER BY  COUNT(weather) DESC ) = 1

)

-- Main Select
SELECT * FROM daily_weather_Agg  
