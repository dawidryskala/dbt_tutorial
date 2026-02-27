{% set incremental_load_flag = 1 %}
{% set last_load = 3 %}

{% set columns_list = ["sales_id", "date_sk", "gross_amount"] %}

Select
    {% for i in columns_list %}
     {{i}}
     {% if not loop.last %}, {% endif %}
    {% endfor %}
FROM 
    {{ ref("bronze_sales") }}
{% if incremental_load_flag == 1 %}
    WHERE date_sk > {{ last_load }}
{% endif %}