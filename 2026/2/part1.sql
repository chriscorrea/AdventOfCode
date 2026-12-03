-- example input:
set variable input_text = 'obbvbroygbvvbgyorvvvvvv';
-- actual input:
--set variable input_text = (select content from read_text('../../inputs/2026-02.txt'));

with

raw_input as (
    -- one row the whole input string
    select trim(getvariable('input_text'), chr(10) || chr(13)) as content
),

steps as (
    -- one row per character position
    select
        unnest(range(1, len(content) + 1)) as step,
        unnest(string_split(content, '')) as to_color
    from raw_input
),

results as (
    select
        step,
        to_color,
        -- start at red
        ((strpos('roygbv', to_color)
          - strpos('roygbv', lag(to_color, 1, 'r') over (order by step))
          -- convert to *positive* forward distance
          + 5) % 6) + 1 as distance
    from steps
)

--select * from hops;

select sum(distance) as answer from results;
