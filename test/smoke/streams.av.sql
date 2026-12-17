CREATE EVENT STREAM moves AS (
  FROM avenger.events
  |> MATCH_RECOGNIZE (
    MEASURES CLASSIFIER() AS phase
    ALL ROWS PER MATCH
    PATTERN (press motion*)
    DEFINE press AS type = 'mouse_down', motion AS type = 'cursor_moved'
  )
);
