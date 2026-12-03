-- note that this is the same as part1.sql, except like 75-83
-- example input:
set variable input_text = '
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
';
-- actual input:
-- set variable input_text = (select content from read_text('../../inputs/2026-01.txt'));

with

raw_input as (
    -- one 'row' with the entire input text
    select getvariable('input_text') as content
),

line_list as (
    -- one row holding all data in a single list column
    select string_split(trim(content, chr(10)), chr(10)) as lines
    from raw_input
),

line_w_numbers as (
    -- one row per line number (w/ line content in list)
    select
        lines,
        unnest(range(1, len(lines) + 1)) as line_no,
    from line_list
),

input_lines as (
    -- one row with line number and content from line_w_numbers
    select
        line_no,
        lines[line_no] as line,
    from line_w_numbers
),

input_ids as (
    -- one row per line_no
    select
        line_no,
        line::integer as id,
    from input_lines
),

id_counts as (
    -- one row per id (with count)
    select
        id,
        count(*) as id_count,
    from input_ids
    group by all
),

least_common_ids as (
    -- one row per id in the bottom 3 (ranked asc)
    select
        rank() over (order by id_count asc) as count_rank,
        id,
        id_count,
    from id_counts
    -- note: could parameterize 3 with a var if this wasn't one-off
    qualify count_rank <= 3
)

-- product() to multiply the bottom 3
select product(id)::bigint as answer
from least_common_ids;
