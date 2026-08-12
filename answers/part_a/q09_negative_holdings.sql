USE InvestmentBankingDW;

SELECT client_id, instrument_id, quantity
FROM fact.Holding
WHERE quantity < 0;
