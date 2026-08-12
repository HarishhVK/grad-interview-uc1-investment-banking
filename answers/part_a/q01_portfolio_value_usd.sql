-- Assumption: Use latest holding and price as of 31-Dec-2025, convert to USD
USE InvestmentBankingDW;

SELECT h.client_id,
       SUM(fact.fn_ConvertCurrency(h.quantity * p.close, h.currency, 'USD', '2025-12-31')) AS portfolio_value_usd
FROM rpt.vw_LatestHolding h
JOIN rpt.vw_LatestInstrumentPrice p ON h.instrument_id = p.instrument_id
WHERE h.as_of_date < '2025-12-31' AND p.price_date <= '2025-12-31'
GROUP BY h.client_id;
