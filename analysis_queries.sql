-- IT Service Desk Ticket Analysis (sample data)
-- Table: tickets(ticket_id, created_date, category, priority, sla_hours, resolution_hours, sla_breached, status)

-- 1. Overall SLA breach rate
SELECT COUNT(*) AS closed_tickets, SUM(CASE WHEN sla_breached='Yes' THEN 1 ELSE 0 END) AS breached,
ROUND(100.0*SUM(CASE WHEN sla_breached='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS breach_pct
FROM tickets WHERE status='Closed';

-- 2. Average resolution time by priority
SELECT priority, COUNT(*) AS tickets, ROUND(AVG(resolution_hours),2) AS avg_resolution_hours
FROM tickets WHERE status='Closed' GROUP BY priority ORDER BY avg_resolution_hours;

-- 3. SLA breach by category
SELECT category, COUNT(*) AS tickets, ROUND(100.0*SUM(CASE WHEN sla_breached='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS breach_pct
FROM tickets WHERE status='Closed' GROUP BY category ORDER BY breach_pct DESC;

-- 4. Monthly ticket trend
SELECT DATE_FORMAT(created_date,'%Y-%m') AS month, COUNT(*) AS tickets FROM tickets GROUP BY month ORDER BY month;
