WITH sales AS 
(
    Select
        sales_id,
        product_sk,
        customer_sk,
        {{ multiply('unit_price', 'quantity') }} as calculated_gross_amount,
        gross_amount,
        payment_method
    FROM 
        {{ref("bronze_sales")}}        
),

products AS
(
    Select
        product_sk,
        category
    FROM 
        {{ref("bronze_product")}}
),

customer AS
(
    Select
        customer_sk,
        gender
    FROM
        {{ref("bronze_customer")}}
),

joined_query as 
(
    Select
        sales.sales_id,
        sales.gross_amount,
        sales.payment_method,
        products.category,
        customer.gender
    FROM 
        sales 
    LEFT JOIN 
        products ON sales.product_sk = products.product_sk
    LEFT JOIN 
        customer ON sales.customer_sk = customer.customer_sk
)

Select
    category,
    gender,
    ROUND(SUM(gross_amount), 2) as total_sales
FROM 
    joined_query
GROUP BY
    category,
    gender
ORDER by 
    total_sales DESC