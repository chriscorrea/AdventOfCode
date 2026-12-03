-- example input:
set variable input_text = 'rybryb'; --should be 32
-- actual input:
--set variable input_text = (select content from read_text('../../inputs/2026-02.txt'));

with

program as (
    -- robot colors as a list
    select string_split(trim(getvariable('input_text'), chr(10) || chr(13)), '') as colors
),

-- program.colors is list of steps (e.g. ['o','b','b','v','b'])
summary as (
    select
        -- number of instructions
        len(colors) as inst_count,

        -- foreach, step to next red
        list_transform(colors, lambda c: (7 - strpos('roygbv', c)) % 6) as steps_to_red
    from program
)
select
    -- 6 steps per instruction/substracting the largest steps-to-red 
    6 * inst_count - list_max(steps_to_red) as answer
from summary;
