CREATE TABLE encounters (
    encounter_id INTEGER,
    diagnosis_category TEXT,
    length_of_stay INTEGER,
    encounter_date TEXT
);

INSERT INTO encounters VALUES
(1, 'Cardiology', 3, '2024-01-15'),
(2, 'Orthopedics', 5, '2024-02-20'),
(3, 'Cardiology', 2, '2024-03-10'),
(4, 'Neurology', 4, '2024-04-05'),
(5, 'Orthopedics', 6, '2024-05-18'),
(6, 'Gastroenterology', 2, '2024-06-12'),
(7, 'Neurology', 3, '2024-07-22'),
(8, 'Cardiology', 1, '2024-08-09'),
(9, 'Orthopedics', 4, '2024-09-30'),
(10, 'Gastroenterology', 3, '2024-10-14'),
(11, 'Cardiology', 5, '2024-11-03'),
(12, 'Neurology', 2, '2024-12-21');

SELECT 
    diagnosis_category,
    COUNT(encounter_id) AS total_encounters,
    ROUND(AVG(length_of_stay), 1) AS avg_length_of_stay
FROM encounters
WHERE encounter_date >= '2024-01-01' AND encounter_date <= '2024-12-31'
GROUP BY diagnosis_category
ORDER BY total_encounters DESC;

