USE InvestmentBankingDW;

SELECT h.client_id, h.instrument_id, i.name, i.status
FROM rpt.vw_LatestHolding h
JOIN dim.vw_CurrentInstrument i ON h.instrument_id = i.surrogate_key
WHERE i.status = 'DELISTED';
