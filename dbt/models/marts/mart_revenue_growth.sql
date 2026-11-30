-- Month-over-month revenue growth using LAG()
with monthly as (
    select
        strftime(date_key, '%Y-%m') as ym,
        sum(total_amount)           as revenue
    from {{ ref('fact_sales') }}
    group by 1
)

select
    ym,
    revenue,
    lag(revenue) over (order by ym) as prev_revenue,
    round(
        100.0 * (revenue - lag(revenue) over (order by ym))
        / lag(revenue) over (order by ym), 2
    ) as growth_pct
from monthly
order by ym