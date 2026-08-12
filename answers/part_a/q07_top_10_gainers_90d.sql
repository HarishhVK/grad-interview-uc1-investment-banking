USE InvestmentBankingDW;

WITH price_change AS (
    SELECT instrument_id,
           FIRST_VALUE([close]) OVER (PARTITION BY instrument_id ORDER BY price_date DESC ROWS BETWEEN 89 FOLLOWING) AS old_price,
           FIRST_VALUE([close]) OVER (PARTITION BY instrument_id ORDER BY price_date DESC) AS latest_price
    FROM fact.InstrumentPrice
)

SELECT TOP 10 instrument_id, ((latest_price - old_price) / old_price) * 100 AS percentage_change
FROM price_change
WHERE old_price IS NOT NULL
ORDER BY pct_change DESC;
