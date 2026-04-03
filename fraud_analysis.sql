//*1. High Amount Fraud*//


SELECT * FROM transactions
WHERE amount > 50000;


 //*2. Failed Transactions*//

 SELECT user_id, COUNT(*) failed_count
FROM transactions
WHERE status = 'failed'
GROUP BY user_id
HAVING COUNT(*) > 1;

//*3: Risk Scoring System*//
SELECT user_id,
       SUM(CASE WHEN amount > 50000 THEN 2 ELSE 0 END) +
       SUM(CASE WHEN status = 'failed' THEN 1 ELSE 0 END) AS risk_score
FROM transactions
GROUP BY user_id;


//*4: Final Fraud Table*//
 
SELECT user_id,
       SUM(CASE WHEN amount > 50000 THEN 2 ELSE 0 END) +
       SUM(CASE WHEN status = 'failed' THEN 1 ELSE 0 END) AS risk_score,
       CASE 
           WHEN SUM(CASE WHEN amount > 50000 THEN 2 ELSE 0 END) > 1 THEN 'HIGH'
           ELSE 'LOW'
       END AS fraud_flag
FROM transactions
GROUP BY user_id;