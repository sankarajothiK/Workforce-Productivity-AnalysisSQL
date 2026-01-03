-- calculate daily working hours

select emp_id,work_date, timestampdiff(HOUR, login_time,logout_time) as Total_hours_of_work from work_logs

-- weekly Overwork detection
SELECT 
    emp_id,
    WEEK(work_date) AS week_no,
    SUM(TIMESTAMPDIFF(HOUR, login_time, logout_time)) AS weekly_hours
FROM work_logs
GROUP BY emp_id, WEEK(work_date)
HAVING weekly_hours > 40;

-- BurnOut Risk Classification

select emp_id,AVG(timestampdiff(HOUR,login_time,logout_time )) as avg_Workinghours,AVG(break_minutes) as avg_break,
CASE
  when AVG(timestampdiff(HOUR,login_time,logout_time )) > 9 and AVG(break_minutes) < 30 then 'High Burnout Risk'
  when AVG(timestampdiff(HOUR,login_time,logout_time )) between 8 and 9  then 'Moderate Risk'
  else 'Low Risk'
  END as burnout_risk
 from work_logs group by emp_id ;

-- Productivity vs Burnout Relationship
SELECT 
    b.emp_id,
    b.burnout_risk,
    p.productivity_score
FROM
(
    SELECT 
        emp_id,
        CASE
            WHEN AVG(TIMESTAMPDIFF(HOUR, login_time, logout_time)) > 9 THEN 'High Burnout Risk'
            ELSE 'Low Risk'
        END AS burnout_risk
    FROM work_logs
    GROUP BY emp_id
) b
JOIN performance_scores p
ON b.emp_id = p.emp_id;
-- department level health analyse
SELECT 
    e.department,
    COUNT(*) AS employees,
    AVG(TIMESTAMPDIFF(HOUR, w.login_time, w.logout_time)) AS avg_hours
FROM employees e
JOIN work_logs w ON e.emp_id = w.emp_id
GROUP BY e.department;
-- Employee productivity Ranking
SELECT 
    e.emp_name,
    p.productivity_score,
    RANK() OVER (ORDER BY p.productivity_score DESC) AS productivity_rank
FROM employees e
JOIN performance_scores p
ON e.emp_id = p.emp_id;
