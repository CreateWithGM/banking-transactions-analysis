
-- 1) Daily transaction volume & fraud rate
SELECT dt, txn_cnt, fraud_cnt,
       ROUND(100.0 * fraud_cnt / NULLIF(txn_cnt,0), 2) AS fraud_rate_pct,
       debit_amt, credit_amt
FROM v_txn_daily
ORDER BY dt;

-- 2) Top 10 merchants by Credit Card spend in 2025
SELECT m.merchant_name, m.category, SUM(t.amount) AS total_spend
FROM transactions t
JOIN accounts a ON a.account_id=t.account_id
JOIN merchants m ON m.merchant_id = t.merchant_id
WHERE a.account_type='CreditCard' AND t.direction='DEBIT'
  AND DATE(t.transaction_ts) BETWEEN '2025-01-01' AND '2025-09-30'
GROUP BY m.merchant_name, m.category
ORDER BY total_spend DESC
LIMIT 10;

-- 3) Customer profitability proxy (fees + interchange - interest expense)
WITH fee_rev AS (
  SELECT a.customer_id,
         SUM(CASE WHEN t.channel='ATM' THEN 1 ELSE 0 END) AS atm_fees,
         SUM(CASE WHEN a.account_type='CreditCard' AND t.direction='DEBIT' THEN 0.0025 * t.amount ELSE 0 END) AS interchange_rev
  FROM transactions t
  JOIN accounts a ON a.account_id=t.account_id
  WHERE DATE(t.transaction_ts) BETWEEN '2025-01-01' AND '2025-09-30'
  GROUP BY a.customer_id
), deposit_interest AS (
  SELECT a.customer_id,
         SUM(CASE WHEN a.account_type IN ('Checking','Savings') THEN a.current_balance * 0.0002 * 273 ELSE 0 END) AS interest_expense_est
  FROM accounts a
  GROUP BY a.customer_id
)
SELECT c.customer_id, c.full_name,
       ROUND(COALESCE(f.atm_fees,0) + COALESCE(f.interchange_rev,0) - COALESCE(d.interest_expense_est,0),2) AS profit_proxy
FROM customers c
LEFT JOIN fee_rev f ON f.customer_id=c.customer_id
LEFT JOIN deposit_interest d ON d.customer_id=c.customer_id
ORDER BY profit_proxy DESC
LIMIT 20;

-- 4) AML monitoring: cash structuring (multiple credits just under 10k in a 7-day window)
WITH cash_credits AS (
  SELECT t.account_id, DATE(t.transaction_ts) AS dt, t.amount
  FROM transactions t
  JOIN accounts a ON a.account_id=t.account_id
  WHERE t.direction='CREDIT' AND t.channel='ATM' AND t.amount BETWEEN 9000 AND 9999.99
)
SELECT c.account_id, COUNT(*) as hits, MIN(dt) as first_dt, MAX(dt) as last_dt
FROM cash_credits c
GROUP BY c.account_id
HAVING COUNT(*) >= 3;

-- 5) Regional product mix
SELECT * FROM v_region_product_mix;

-- 6) NPL ratio (90+ DPD + ChargedOff)
SELECT SUM(CASE WHEN status IN ('90+DPD','ChargedOff') THEN principal_amount ELSE 0 END)*1.0
       / NULLIF(SUM(principal_amount),0) AS npl_ratio
FROM loans;

-- 7) Delinquency buckets count
SELECT status, COUNT(*) AS loans, SUM(principal_amount) as principal
FROM loans
GROUP BY status
ORDER BY CASE status
           WHEN 'Current' THEN 1 WHEN '30DPD' THEN 2 WHEN '60DPD' THEN 3
           WHEN '90+DPD' THEN 4 WHEN 'ChargedOff' THEN 5 ELSE 6 END;

-- 8) Monthly payments trend (2025)
SELECT * FROM v_payments_monthly ORDER BY ym;
