# Write your MySQL query statement below

with NeighborLogs as(
    select num,
        Lag(num,1) over (order by id) as prev_num,
        lead(num,1) over (order by id) as next_num
    from logs
)

select distinct num as ConsecutiveNums
from NeighborLogs
where num = prev_num
    and num = next_num