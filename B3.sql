SELECT s.email
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);