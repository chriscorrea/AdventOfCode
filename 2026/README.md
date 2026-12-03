# 2026 Advent of Code

This is an experiment in completing [Advent of Code 2026](https://adventofcode.com/2026) challenges in [DuckDB](https://duckdb.org/) SQL.

My hypothesis is that recursive CTEs and python-like list comprehensions will make SQL usable (though probably not very readable) for the loops, grids, and graphs these puzzles typically require.

## Reference 

- [Recursive CTEs](https://duckdb.org/docs/stable/sql/query_syntax/with#recursive-ctes)
    - ...with [`USING KEY`](https://duckdb.org/2025/05/23/using-key#using-a-key-to-cure-amnesia)

- [List comprehensions](https://duckdb.org/docs/stable/sql/functions/list#list-comprehension) and [lambda functions](https://duckdb.org/docs/stable/sql/functions/lambda)

- [`unnest`](https://duckdb.org/docs/stable/sql/query_syntax/unnest)

- [`read_csv`](https://duckdb.org/docs/stable/data/csv/overview) [`read_text`](https://duckdb.org/docs/stable/guides/file_formats/read_file) for loading data

- [Window functions](https://duckdb.org/docs/2.0/sql/functions/window_functions) (needed `lag` for day 2)