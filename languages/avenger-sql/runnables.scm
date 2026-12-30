; A run arrow on each top-level statement of a script that has rows: a query, or a statement that
; makes a table. Its task opens `avenger view` on the statement at the arrow's line, which shows
; a query with the queries of its file that change it and that it changes, or the table that a
; statement makes. A module's statements and a function's body take none.

((script
  [
    (query)
    (create_table_stmt)
    (create_external_table_stmt)
    (create_view_stmt)
    (load_data_stmt)
  ] @run)
  (#set! tag avenger-view))

; The arrow of the whole file, whose task opens `avenger view` on the file alone, which shows
; every query of the script. It is on the first statement of a script of two queries or more, so
; a script of one query, a data script without queries, and a module take none.
;
; A first statement without rows, such as a `DECLARE`, has no arrow of its own, so the arrow of
; the file is alone in its row.
((script
  .
  [
    (create_constant_stmt)
    (create_function_stmt)
    (create_schema_stmt)
    (declare_stmt)
    (import_stmt)
    (import_stylesheet_stmt)
    (create_stream_stmt)
    (insert_stmt)
    (set_stmt)
  ] @run
  (query)
  (query))
  (#set! tag avenger-view-file))

; A first statement with rows has the arrow of its statement in the same row, and Zed keeps one
; arrow in a row, the last that its queries give. So these patterns, after the pattern of the
; statements, give the row one arrow of both tasks: the statement, and the whole file.
((script
  .
  (query) @run
  (query))
  (#set! tag avenger-view)
  (#set! tag avenger-view-file))

((script
  .
  [
    (create_table_stmt)
    (create_external_table_stmt)
    (create_view_stmt)
    (load_data_stmt)
  ] @run
  (query)
  (query))
  (#set! tag avenger-view)
  (#set! tag avenger-view-file))
