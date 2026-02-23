{% test generic_non_negative(model, column_name) %}

Select 
    *
FROM
    {{  model  }}
WHERE 
    {{  column_name }} < 0

{% endtest %}