CREATE TABLE c2 (id INT, name VARCHAR(50));
CREATE TABLE o2 (id INT, customer_id INT, total INT);

INSERT INTO c2 VALUES (1,'Ali'),(2,'Vali');
INSERT INTO o2 VALUES (1,1,200),(2,1,250),(3,2,100);

SELECT c.name, SUM(o.total)
FROM c2 c
JOIN o2 o ON c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total) > 400;
