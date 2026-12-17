-- Summaries of the datasets.
CREATE TABLE large_cars AS (
  FROM vega_datasets.cars
  |> WHERE Weight_in_lbs > 3000
);

CREATE TABLE heavy_by_origin AS (
  FROM large_cars
  |> AGGREGATE COUNT(*) AS cars GROUP BY Origin
);

CREATE VIEW wet_days AS (
  FROM vega_datasets.seattle_weather
  |> WHERE precipitation > 0
);
