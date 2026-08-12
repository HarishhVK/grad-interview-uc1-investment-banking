USE InvestmentBankingDW;

SELECT t.client_id, t.transaction_id, t.trade_date
FROM fact.[Transaction] t
JOIN dim.Client c
  ON t.client_id = c.business_key
WHERE t.trade_date > c.effective_to AND c.effective_to IS NOT NULL;
