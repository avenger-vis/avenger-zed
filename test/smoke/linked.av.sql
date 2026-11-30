--| A slider and the chart that reads its variable, in one loose script. The arrow of either
--| opens both in one window, the arrow of the last query opens it alone, and the arrow of this
--| comment opens every query of the script.
DECLARE least INT64 DEFAULT 2;

FROM one_row
|> AGGREGATE slider(least, domain => [0, 5], title => 'Least value') AS controls;

FROM UNNEST([1, 2, 3, 4, 5]) AS n
|> WHERE n >= least
|> AGGREGATE mark_bar(x => n, y => SUM(n)) AS chart;

FROM UNNEST([1, 2, 3]) AS n
|> AGGREGATE mark_symbol(x => n, y => n) AS chart
