    WITH sales AS(
        SELECT
            sales_id,
            product_sk,
            customer_sk,
            {{Fact_Aggregations_multiply("unit_price","quantity")}} AS Caluclated_grossAMT,
            gross_amount,
            payment_method
        FROM
            {{ref('bronze_sales')}}
    ),

    product AS(
        SELECT
            product_sk,
            product_name,
            category
        FROM
            {{ref('bronze_product')}}
    ),

    customer AS(
        SELECT
            customer_sk,
            gender
        FROM
            {{ref('bronze_customer')}}
    ),

    join_query AS(

        SELECT
            sales.sales_id,
            sales.gross_amount,
            sales.payment_method,
            product.category,
            customer.gender
        FROM
            sales
        JOIN
            product ON sales.product_sk = product.product_sk
        JOIN
            customer  ON sales.customer_sk = customer.customer_sk
    )
    SELECT
        category,
        gender,
        sum(gross_amount) AS Total_Sales
    FROM
        join_query
    GROUP BY
        category,
        gender
    ORDER BY
        Total_Sales DESC