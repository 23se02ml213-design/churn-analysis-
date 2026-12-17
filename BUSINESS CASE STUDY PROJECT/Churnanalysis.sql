CREATE DATABASE CustomerSubscriptionsDB;
USE CustomerSubscriptionsDB;

CREATE TABLE CustomerSubscriptionsDB (
 CustomerID VARCHAR(20) PRIMARY KEY,
 Name VARCHAR(100) NOT NULL,
 Age INT NOT NULL,
 Gender VARCHAR(10) NOT NULL,
 SubscriptionType VARCHAR(20) NOT NULL,
 SubscriptionDate DATE NOT NULL,
 LastLoginDate DATE NOT NULL,
 TotalSessions INT NOT NULL,
 FeedbackScore INT NOT NULL,
 IsChurned TINYINT(1) NOT NULL,
 AgeGroup VARCHAR(10) NOT NULL,
 CHECK (Age BETWEEN 18 AND 100),
 CHECK (FeedbackScore BETWEEN 1 AND 10),
 CHECK (IsChurned IN (0,1))
);
-- Insert all 100 dataset records
INSERT INTO CustomerSubscriptionsDB
(CustomerID,Name,Age,Gender,SubscriptionType,SubscriptionDate,LastLoginDate,TotalSessions,FeedbackScore,IsChurned,AgeGroup)
VALUES
('CUST001','Vihaan Mehta',27,'Male','Yearly','2024-12-23','2026-10-27',19,4,0,'26-35'),
('CUST002','Sai Joshi',23,'Female','Monthly','2025-02-22','2026-12-04',4,6,0,'18-25'),
('CUST003','Diya Singh',30,'Female','Monthly','2026-04-19','2026-11-12',11,7,0,'26-35'),
('CUST004','Sai Rao',28,'Female','Quarterly','2025-01-04','2026-11-11',19,7,0,'26-35'),
('CUST005','Arjun Shah',28,'Female','Yearly','2025-04-30','2026-11-23',32,6,0,'26-35'),
('CUST006','Isha Nair',56,'Male','Quarterly','2026-11-04','2026-11-04',10,4,1,'56+'),
('CUST007','Krish Gupta',48,'Male','Monthly','2024-07-26','2026-07-01',13,5,1,'46-55'),
('CUST008','Vivaan Verma',67,'Female','Quarterly','2025-06-04','2026-12-07',18,9,0,'56+'),
('CUST009','Tara Nair',63,'Female','Quarterly','2025-03-24','2026-10-27',18,6,0,'56+'),
('CUST010','Vivaan Singh',39,'Male','Quarterly','2026-08-31','2026-12-04',15,9,0,'36-45'),
('CUST011','Vivaan Pillai',64,'Female','Monthly','2024-11-06','2026-08-09',0,3,1,'56+'),
('CUST012','Arjun Rao',28,'Male','Monthly','2024-04-06','2026-10-13',20,7,1,'26-35'),
('CUST013','Kavya Rao',59,'Male','Monthly','2026-04-03','2026-11-03',13,7,0,'56+'),
('CUST014','Diya Singh',56,'Female','Monthly','2024-10-24','2026-08-02',12,4,1,'56+'),
('CUST015','Anaya Shah',34,'Female','Monthly','2025-04-11','2026-09-13',12,7,1,'26-35'),
('CUST016','Mira Patel',19,'Other','Quarterly','2025-04-20','2026-07-27',5,6,1,'18-25'),
('CUST017','Aarav Nair',23,'Female','Monthly','2026-06-28','2026-12-12',17,8,0,'18-25'),
('CUST018','Sai Singh',69,'Female','Monthly','2024-01-07','2026-08-28',6,5,1,'56+'),
('CUST019','Mira Pillai',42,'Female','Monthly','2024-11-25','2026-12-13',0,3,0,'36-45'),
('CUST020','Nisha Sharma',58,'Female','Monthly','2026-10-30','2026-11-10',10,8,0,'56+'),
('CUST021','Meera Patel',21,'Male','Monthly','2025-12-20','2026-08-22',8,6,1,'18-25'),
('CUST022','Arjun Joshi',54,'Male','Monthly','2024-06-30','2026-10-25',4,7,0,'46-55'),
('CUST023','Mira Mistry',66,'Female','Monthly','2026-01-03','2026-12-11',6,3,0,'56+'),
('CUST024','Priya Sharma',38,'Male','Yearly','2026-08-24','2026-10-29',26,6,0,'36-45'),
('CUST025','Tara Mistry',20,'Female','Monthly','2024-08-19','2026-12-14',4,5,0,'18-25'),
('CUST026','Aarav Mehta',40,'Female','Monthly','2024-04-07','2026-12-01',15,6,0,'36-45'),
('CUST027','Isha Mehta',62,'Male','Yearly','2025-04-21','2026-11-24',13,8,0,'56+'),
('CUST028','Nisha Joshi',58,'Male','Monthly','2026-06-15','2026-09-04',10,7,1,'56+'),
('CUST029','Kavya Patel',30,'Female','Monthly','2025-10-07','2026-10-03',2,4,1,'26-35'),
('CUST030','Neha Shah',31,'Female','Monthly','2024-03-27','2026-12-12',10,5,0,'26-35'),
('CUST031','Riya Singh',45,'Other','Monthly','2026-06-11','2026-09-10',8,8,1,'36-45'),
('CUST032','Tara Nair',34,'Male','Quarterly','2025-05-08','2026-12-12',15,6,0,'26-35'),
('CUST033','Aarav Pillai',25,'Male','Quarterly','2026-01-28','2026-10-18',14,10,0,'18-25'),
('CUST034','Aditi Pillai',39,'Male','Monthly','2024-04-11','2026-12-01',8,5,0,'36-45'),
('CUST035','Isha Mistry',54,'Female','Yearly','2026-03-25','2026-12-06',19,8,0,'46-55'),
('CUST036','Aditya Patel',67,'Male','Monthly','2026-10-19','2026-12-02',6,3,1,'56+'),
('CUST037','Vivaan Verma',57,'Female','Monthly','2026-09-15','2026-11-03',9,10,0,'56+'),
('CUST038','Anaya Sharma',48,'Male','Monthly','2024-05-28','2026-11-24',0,5,0,'46-55'),
('CUST039','Vihaan Verma',43,'Male','Monthly','2025-07-05','2026-11-03',13,6,0,'36-45'),
('CUST040','Vivaan Mistry',58,'Male','Yearly','2025-07-23','2026-10-22',21,4,0,'56+'),
('CUST041','Reyansh Desai',61,'Female','Monthly','2024-06-25','2026-11-07',12,8,0,'56+'),
('CUST042','Ishita Gupta',39,'Female','Monthly','2026-04-11','2026-12-06',0,5,0,'36-45'),
('CUST043','Aarav Pillai',33,'Female','Quarterly','2024-06-13','2026-08-24',0,6,1,'26-35'),
('CUST044','Arjun Mistry',70,'Female','Monthly','2025-02-09','2026-10-24',8,5,0,'56+'),
('CUST045','Mira Sharma',27,'Male','Quarterly','2026-03-08','2026-10-29',30,7,0,'26-35'),
('CUST046','Rahul Singh',27,'Female','Yearly','2025-05-06','2026-11-29',27,4,0,'26-35'),
('CUST047','Rahul Shah',42,'Male','Quarterly','2026-08-28','2026-12-15',18,9,0,'36-45'),
('CUST048','Anaya Trivedi',19,'Female','Monthly','2025-03-29','2026-11-30',9,7,0,'18-25'),
('CUST049','Meera Sharma',57,'Male','Quarterly','2026-01-21','2026-12-13',10,6,0,'56+'),
('CUST050','Neha Gupta',70,'Male','Monthly','2024-03-10','2026-11-04',0,3,0,'56+'),
('CUST051','Riya Mehta',34,'Male','Yearly','2026-10-09','2026-12-13',16,5,0,'26-35'),
('CUST052','Krish Pillai',51,'Female','Yearly','2024-11-26','2026-10-27',21,8,0,'46-55'),
('CUST053','Isha Sharma',68,'Male','Monthly','2025-12-14','2026-07-26',0,3,1,'56+'),
('CUST054','Sai Kapoor',54,'Male','Quarterly','2025-08-10','2026-12-11',10,8,0,'46-55'),
('CUST055','Riya Nair',46,'Other','Quarterly','2025-04-23','2026-12-08',13,8,0,'46-55'),
('CUST056','Anaya Verma',60,'Male','Quarterly','2025-04-15','2026-11-16',11,6,0,'56+'),
('CUST057','Rahul Gupta',55,'Other','Monthly','2026-02-20','2026-09-11',1,3,1,'46-55'),
('CUST058','Priya Nair',64,'Female','Quarterly','2026-04-08','2026-09-12',10,1,1,'56+'),
('CUST059','Vivaan Mistry',45,'Male','Monthly','2024-09-13','2026-09-26',6,4,1,'36-45'),
('CUST060','Aditi Kapoor',47,'Female','Quarterly','2024-05-26','2026-11-18',8,8,0,'46-55'),
('CUST061','Isha Patel',53,'Female','Yearly','2024-10-30','2026-10-31',30,8,0,'46-55'),
('CUST062','Meera Mehta',54,'Male','Monthly','2024-08-03','2026-09-03',0,4,1,'46-55'),
('CUST063','Vivaan Iyer',36,'Male','Monthly','2026-07-23','2026-08-25',7,4,1,'36-45'),
('CUST064','Nisha Verma',66,'Male','Quarterly','2024-07-08','2026-11-17',29,9,0,'56+'),
('CUST065','Riya Patel',63,'Male','Monthly','2026-03-24','2026-07-21',7,5,1,'56+'),
('CUST066','Karan Iyer',29,'Female','Monthly','2025-03-09','2026-12-14',6,5,0,'26-35'),
('CUST067','Krish Singh',68,'Other','Yearly','2025-08-13','2026-12-11',14,5,0,'56+'),
('CUST068','Tara Iyer',55,'Female','Quarterly','2025-12-05','2026-11-04',3,7,0,'46-55'),
('CUST069','Riya Mehta',32,'Female','Quarterly','2024-12-17','2026-11-18',24,8,0,'26-35'),
('CUST070','Rahul Trivedi',18,'Male','Quarterly','2025-07-02','2026-11-06',3,4,0,'18-25'),
('CUST071','Anaya Mistry',69,'Female','Monthly','2024-12-10','2026-12-16',7,5,0,'56+'),
('CUST072','Vihaan Pillai',62,'Male','Yearly','2026-01-08','2026-12-11',24,10,0,'56+'),
('CUST073','Ishita Verma',58,'Male','Yearly','2024-11-18','2026-11-16',23,5,0,'56+'),
('CUST074','Reyansh Desai',61,'Female','Monthly','2026-03-02','2026-10-23',12,10,0,'56+'),
('CUST075','Rahul Shah',61,'Female','Monthly','2025-01-25','2026-11-07',12,8,0,'56+'),
('CUST076','Aarav Mistry',34,'Female','Quarterly','2026-01-18','2026-11-17',14,7,0,'26-35'),
('CUST077','Anaya Joshi',35,'Male','Quarterly','2024-02-08','2026-06-23',10,6,1,'26-35'),
('CUST078','Aanya Patel',56,'Male','Yearly','2026-07-07','2026-11-08',27,3,0,'56+'),
('CUST079','Dev Kapoor',53,'Female','Monthly','2025-10-08','2026-11-04',10,5,0,'46-55'),
('CUST080','Priya Kapoor',66,'Female','Yearly','2024-03-19','2026-09-10',21,9,1,'56+'),
('CUST081','Aanya Iyer',70,'Female','Yearly','2026-09-24','2026-10-21',17,8,0,'56+'),
('CUST082','Aditya Shah',45,'Female','Quarterly','2024-07-25','2026-10-23',21,7,0,'36-45'),
('CUST083','Dev Mistry',33,'Male','Quarterly','2026-03-15','2026-11-29',3,5,0,'26-35'),
('CUST084','Aditya Nair',26,'Female','Monthly','2024-07-14','2026-09-26',4,4,1,'26-35'),
('CUST085','Isha Kapoor',42,'Female','Monthly','2025-11-05','2026-10-22',13,10,0,'36-45'),
('CUST086','Aditya Nair',28,'Male','Monthly','2026-07-09','2026-08-18',0,5,1,'26-35'),
('CUST087','Karan Verma',31,'Female','Monthly','2024-09-22','2026-10-30',0,4,0,'26-35'),
('CUST088','Karan Desai',51,'Female','Monthly','2025-01-04','2026-11-05',6,3,0,'46-55'),
('CUST089','Diya Kapoor',26,'Male','Quarterly','2025-08-02','2026-12-03',5,6,0,'26-35'),
('CUST090','Vihaan Joshi',34,'Male','Quarterly','2024-07-02','2026-12-08',13,8,0,'26-35'),
('CUST091','Karan Desai',53,'Male','Quarterly','2025-08-21','2026-10-19',16,8,0,'46-55'),
('CUST092','Karan Verma',56,'Female','Quarterly','2025-03-27','2026-12-12',7,4,0,'56+'),
('CUST093','Aarav Verma',33,'Female','Monthly','2026-10-27','2026-10-27',2,3,1,'26-35'),
('CUST094','Diya Trivedi',60,'Male','Monthly','2026-01-03','2026-10-31',8,9,0,'56+'),
('CUST095','Reyansh Kapoor',58,'Male','Quarterly','2025-09-27','2026-11-03',14,8,0,'56+'),
('CUST096','Meera Shah',28,'Male','Monthly','2024-03-12','2026-08-18',8,6,1,'26-35'),
('CUST097','Kavya Mistry',36,'Female','Quarterly','2024-08-06','2026-11-09',14,9,0,'36-45'),
('CUST098','Aditi Kapoor',70,'Female','Quarterly','2025-03-15','2026-12-05',9,7,0,'56+'),
('CUST099','Karan Sharma',27,'Male','Monthly','2026-06-26','2026-10-30',17,7,0,'26-35'),
('CUST100','Aanya Shah',51,'Female','Yearly','2026-03-02','2026-11-27',27,8,0,'46-55');

+------------+----------------+-----+--------+------------------+------------------+---------------+---------------+---------------+-----------+----------+
| CustomerID | Name           | Age | Gender | SubscriptionType | SubscriptionDate | LastLoginDate | TotalSessions | FeedbackScore | IsChurned | AgeGroup |
+------------+----------------+-----+--------+------------------+------------------+---------------+---------------+---------------+-----------+----------+
| CUST001    | Vihaan Mehta   |  27 | Male   | Yearly           | 2024-12-23       | 2026-10-27    |            19 |             4 |         0 | 26-35    |
| CUST002    | Sai Joshi      |  23 | Female | Monthly          | 2025-02-22       | 2026-12-04    |             4 |             6 |         0 | 18-25    |
| CUST003    | Diya Singh     |  30 | Female | Monthly          | 2026-04-19       | 2026-11-12    |            11 |             7 |         0 | 26-35    |
| CUST004    | Sai Rao        |  28 | Female | Quarterly        | 2025-01-04       | 2026-11-11    |            19 |             7 |         0 | 26-35    |
| CUST005    | Arjun Shah     |  28 | Female | Yearly           | 2025-04-30       | 2026-11-23    |            32 |             6 |         0 | 26-35    |
| CUST006    | Isha Nair      |  56 | Male   | Quarterly        | 2026-11-04       | 2026-11-04    |            10 |             4 |         1 | 56+      |
| CUST007    | Krish Gupta    |  48 | Male   | Monthly          | 2024-07-26       | 2026-07-01    |            13 |             5 |         1 | 46-55    |
| CUST008    | Vivaan Verma   |  67 | Female | Quarterly        | 2025-06-04       | 2026-12-07    |            18 |             9 |         0 | 56+      |
| CUST009    | Tara Nair      |  63 | Female | Quarterly        | 2025-03-24       | 2026-10-27    |            18 |             6 |         0 | 56+      |
| CUST010    | Vivaan Singh   |  39 | Male   | Quarterly        | 2026-08-31       | 2026-12-04    |            15 |             9 |         0 | 36-45    |
| CUST011    | Vivaan Pillai  |  64 | Female | Monthly          | 2024-11-06       | 2026-08-09    |             0 |             3 |         1 | 56+      |
| CUST012    | Arjun Rao      |  28 | Male   | Monthly          | 2024-04-06       | 2026-10-13    |            20 |             7 |         1 | 26-35    |
| CUST013    | Kavya Rao      |  59 | Male   | Monthly          | 2026-04-03       | 2026-11-03    |            13 |             7 |         0 | 56+      |
| CUST014    | Diya Singh     |  56 | Female | Monthly          | 2024-10-24       | 2026-08-02    |            12 |             4 |         1 | 56+      |
| CUST015    | Anaya Shah     |  34 | Female | Monthly          | 2025-04-11       | 2026-09-13    |            12 |             7 |         1 | 26-35    |
| CUST016    | Mira Patel     |  19 | Other  | Quarterly        | 2025-04-20       | 2026-07-27    |             5 |             6 |         1 | 18-25    |
| CUST017    | Aarav Nair     |  23 | Female | Monthly          | 2026-06-28       | 2026-12-12    |            17 |             8 |         0 | 18-25    |
| CUST018    | Sai Singh      |  69 | Female | Monthly          | 2024-01-07       | 2026-08-28    |             6 |             5 |         1 | 56+      |
| CUST019    | Mira Pillai    |  42 | Female | Monthly          | 2024-11-25       | 2026-12-13    |             0 |             3 |         0 | 36-45    |
| CUST020    | Nisha Sharma   |  58 | Female | Monthly          | 2026-10-30       | 2026-11-10    |            10 |             8 |         0 | 56+      |
| CUST021    | Meera Patel    |  21 | Male   | Monthly          | 2025-12-20       | 2026-08-22    |             8 |             6 |         1 | 18-25    |
| CUST022    | Arjun Joshi    |  54 | Male   | Monthly          | 2024-06-30       | 2026-10-25    |             4 |             7 |         0 | 46-55    |
| CUST023    | Mira Mistry    |  66 | Female | Monthly          | 2026-01-03       | 2026-12-11    |             6 |             3 |         0 | 56+      |
| CUST024    | Priya Sharma   |  38 | Male   | Yearly           | 2026-08-24       | 2026-10-29    |            26 |             6 |         0 | 36-45    |
| CUST025    | Tara Mistry    |  20 | Female | Monthly          | 2024-08-19       | 2026-12-14    |             4 |             5 |         0 | 18-25    |
| CUST026    | Aarav Mehta    |  40 | Female | Monthly          | 2024-04-07       | 2026-12-01    |            15 |             6 |         0 | 36-45    |
| CUST027    | Isha Mehta     |  62 | Male   | Yearly           | 2025-04-21       | 2026-11-24    |            13 |             8 |         0 | 56+      |
| CUST028    | Nisha Joshi    |  58 | Male   | Monthly          | 2026-06-15       | 2026-09-04    |            10 |             7 |         1 | 56+      |
| CUST029    | Kavya Patel    |  30 | Female | Monthly          | 2025-10-07       | 2026-10-03    |             2 |             4 |         1 | 26-35    |
| CUST030    | Neha Shah      |  31 | Female | Monthly          | 2024-03-27       | 2026-12-12    |            10 |             5 |         0 | 26-35    |
| CUST031    | Riya Singh     |  45 | Other  | Monthly          | 2026-06-11       | 2026-09-10    |             8 |             8 |         1 | 36-45    |
| CUST032    | Tara Nair      |  34 | Male   | Quarterly        | 2025-05-08       | 2026-12-12    |            15 |             6 |         0 | 26-35    |
| CUST033    | Aarav Pillai   |  25 | Male   | Quarterly        | 2026-01-28       | 2026-10-18    |            14 |            10 |         0 | 18-25    |
| CUST034    | Aditi Pillai   |  39 | Male   | Monthly          | 2024-04-11       | 2026-12-01    |             8 |             5 |         0 | 36-45    |
| CUST035    | Isha Mistry    |  54 | Female | Yearly           | 2026-03-25       | 2026-12-06    |            19 |             8 |         0 | 46-55    |
| CUST036    | Aditya Patel   |  67 | Male   | Monthly          | 2026-10-19       | 2026-12-02    |             6 |             3 |         1 | 56+      |
| CUST037    | Vivaan Verma   |  57 | Female | Monthly          | 2026-09-15       | 2026-11-03    |             9 |            10 |         0 | 56+      |
| CUST038    | Anaya Sharma   |  48 | Male   | Monthly          | 2024-05-28       | 2026-11-24    |             0 |             5 |         0 | 46-55    |
| CUST039    | Vihaan Verma   |  43 | Male   | Monthly          | 2025-07-05       | 2026-11-03    |            13 |             6 |         0 | 36-45    |
| CUST040    | Vivaan Mistry  |  58 | Male   | Yearly           | 2025-07-23       | 2026-10-22    |            21 |             4 |         0 | 56+      |
| CUST041    | Reyansh Desai  |  61 | Female | Monthly          | 2024-06-25       | 2026-11-07    |            12 |             8 |         0 | 56+      |
| CUST042    | Ishita Gupta   |  39 | Female | Monthly          | 2026-04-11       | 2026-12-06    |             0 |             5 |         0 | 36-45    |
| CUST043    | Aarav Pillai   |  33 | Female | Quarterly        | 2024-06-13       | 2026-08-24    |             0 |             6 |         1 | 26-35    |
| CUST044    | Arjun Mistry   |  70 | Female | Monthly          | 2025-02-09       | 2026-10-24    |             8 |             5 |         0 | 56+      |
| CUST045    | Mira Sharma    |  27 | Male   | Quarterly        | 2026-03-08       | 2026-10-29    |            30 |             7 |         0 | 26-35    |
| CUST046    | Rahul Singh    |  27 | Female | Yearly           | 2025-05-06       | 2026-11-29    |            27 |             4 |         0 | 26-35    |
| CUST047    | Rahul Shah     |  42 | Male   | Quarterly        | 2026-08-28       | 2026-12-15    |            18 |             9 |         0 | 36-45    |
| CUST048    | Anaya Trivedi  |  19 | Female | Monthly          | 2025-03-29       | 2026-11-30    |             9 |             7 |         0 | 18-25    |
| CUST049    | Meera Sharma   |  57 | Male   | Quarterly        | 2026-01-21       | 2026-12-13    |            10 |             6 |         0 | 56+      |
| CUST050    | Neha Gupta     |  70 | Male   | Monthly          | 2024-03-10       | 2026-11-04    |             0 |             3 |         0 | 56+      |
| CUST051    | Riya Mehta     |  34 | Male   | Yearly           | 2026-10-09       | 2026-12-13    |            16 |             5 |         0 | 26-35    |
| CUST052    | Krish Pillai   |  51 | Female | Yearly           | 2024-11-26       | 2026-10-27    |            21 |             8 |         0 | 46-55    |
| CUST053    | Isha Sharma    |  68 | Male   | Monthly          | 2025-12-14       | 2026-07-26    |             0 |             3 |         1 | 56+      |
| CUST054    | Sai Kapoor     |  54 | Male   | Quarterly        | 2025-08-10       | 2026-12-11    |            10 |             8 |         0 | 46-55    |
| CUST055    | Riya Nair      |  46 | Other  | Quarterly        | 2025-04-23       | 2026-12-08    |            13 |             8 |         0 | 46-55    |
| CUST056    | Anaya Verma    |  60 | Male   | Quarterly        | 2025-04-15       | 2026-11-16    |            11 |             6 |         0 | 56+      |
| CUST057    | Rahul Gupta    |  55 | Other  | Monthly          | 2026-02-20       | 2026-09-11    |             1 |             3 |         1 | 46-55    |
| CUST058    | Priya Nair     |  64 | Female | Quarterly        | 2026-04-08       | 2026-09-12    |            10 |             1 |         1 | 56+      |
| CUST059    | Vivaan Mistry  |  45 | Male   | Monthly          | 2024-09-13       | 2026-09-26    |             6 |             4 |         1 | 36-45    |
| CUST060    | Aditi Kapoor   |  47 | Female | Quarterly        | 2024-05-26       | 2026-11-18    |             8 |             8 |         0 | 46-55    |
| CUST061    | Isha Patel     |  53 | Female | Yearly           | 2024-10-30       | 2026-10-31    |            30 |             8 |         0 | 46-55    |
| CUST062    | Meera Mehta    |  54 | Male   | Monthly          | 2024-08-03       | 2026-09-03    |             0 |             4 |         1 | 46-55    |
| CUST063    | Vivaan Iyer    |  36 | Male   | Monthly          | 2026-07-23       | 2026-08-25    |             7 |             4 |         1 | 36-45    |
| CUST064    | Nisha Verma    |  66 | Male   | Quarterly        | 2024-07-08       | 2026-11-17    |            29 |             9 |         0 | 56+      |
| CUST065    | Riya Patel     |  63 | Male   | Monthly          | 2026-03-24       | 2026-07-21    |             7 |             5 |         1 | 56+      |
| CUST066    | Karan Iyer     |  29 | Female | Monthly          | 2025-03-09       | 2026-12-14    |             6 |             5 |         0 | 26-35    |
| CUST067    | Krish Singh    |  68 | Other  | Yearly           | 2025-08-13       | 2026-12-11    |            14 |             5 |         0 | 56+      |
| CUST068    | Tara Iyer      |  55 | Female | Quarterly        | 2025-12-05       | 2026-11-04    |             3 |             7 |         0 | 46-55    |
| CUST069    | Riya Mehta     |  32 | Female | Quarterly        | 2024-12-17       | 2026-11-18    |            24 |             8 |         0 | 26-35    |
| CUST070    | Rahul Trivedi  |  18 | Male   | Quarterly        | 2025-07-02       | 2026-11-06    |             3 |             4 |         0 | 18-25    |
| CUST071    | Anaya Mistry   |  69 | Female | Monthly          | 2024-12-10       | 2026-12-16    |             7 |             5 |         0 | 56+      |
| CUST072    | Vihaan Pillai  |  62 | Male   | Yearly           | 2026-01-08       | 2026-12-11    |            24 |            10 |         0 | 56+      |
| CUST073    | Ishita Verma   |  58 | Male   | Yearly           | 2024-11-18       | 2026-11-16    |            23 |             5 |         0 | 56+      |
| CUST074    | Reyansh Desai  |  61 | Female | Monthly          | 2026-03-02       | 2026-10-23    |            12 |            10 |         0 | 56+      |
| CUST075    | Rahul Shah     |  61 | Female | Monthly          | 2025-01-25       | 2026-11-07    |            12 |             8 |         0 | 56+      |
| CUST076    | Aarav Mistry   |  34 | Female | Quarterly        | 2026-01-18       | 2026-11-17    |            14 |             7 |         0 | 26-35    |
| CUST077    | Anaya Joshi    |  35 | Male   | Quarterly        | 2024-02-08       | 2026-06-23    |            10 |             6 |         1 | 26-35    |
| CUST078    | Aanya Patel    |  56 | Male   | Yearly           | 2026-07-07       | 2026-11-08    |            27 |             3 |         0 | 56+      |
| CUST079    | Dev Kapoor     |  53 | Female | Monthly          | 2025-10-08       | 2026-11-04    |            10 |             5 |         0 | 46-55    |
| CUST080    | Priya Kapoor   |  66 | Female | Yearly           | 2024-03-19       | 2026-09-10    |            21 |             9 |         1 | 56+      |
| CUST081    | Aanya Iyer     |  70 | Female | Yearly           | 2026-09-24       | 2026-10-21    |            17 |             8 |         0 | 56+      |
| CUST082    | Aditya Shah    |  45 | Female | Quarterly        | 2024-07-25       | 2026-10-23    |            21 |             7 |         0 | 36-45    |
| CUST083    | Dev Mistry     |  33 | Male   | Quarterly        | 2026-03-15       | 2026-11-29    |             3 |             5 |         0 | 26-35    |
| CUST084    | Aditya Nair    |  26 | Female | Monthly          | 2024-07-14       | 2026-09-26    |             4 |             4 |         1 | 26-35    |
| CUST085    | Isha Kapoor    |  42 | Female | Monthly          | 2025-11-05       | 2026-10-22    |            13 |            10 |         0 | 36-45    |
| CUST086    | Aditya Nair    |  28 | Male   | Monthly          | 2026-07-09       | 2026-08-18    |             0 |             5 |         1 | 26-35    |
| CUST087    | Karan Verma    |  31 | Female | Monthly          | 2024-09-22       | 2026-10-30    |             0 |             4 |         0 | 26-35    |
| CUST088    | Karan Desai    |  51 | Female | Monthly          | 2025-01-04       | 2026-11-05    |             6 |             3 |         0 | 46-55    |
| CUST089    | Diya Kapoor    |  26 | Male   | Quarterly        | 2025-08-02       | 2026-12-03    |             5 |             6 |         0 | 26-35    |
| CUST090    | Vihaan Joshi   |  34 | Male   | Quarterly        | 2024-07-02       | 2026-12-08    |            13 |             8 |         0 | 26-35    |
| CUST091    | Karan Desai    |  53 | Male   | Quarterly        | 2025-08-21       | 2026-10-19    |            16 |             8 |         0 | 46-55    |
| CUST092    | Karan Verma    |  56 | Female | Quarterly        | 2025-03-27       | 2026-12-12    |             7 |             4 |         0 | 56+      |
| CUST093    | Aarav Verma    |  33 | Female | Monthly          | 2026-10-27       | 2026-10-27    |             2 |             3 |         1 | 26-35    |
| CUST094    | Diya Trivedi   |  60 | Male   | Monthly          | 2026-01-03       | 2026-10-31    |             8 |             9 |         0 | 56+      |
| CUST095    | Reyansh Kapoor |  58 | Male   | Quarterly        | 2025-09-27       | 2026-11-03    |            14 |             8 |         0 | 56+      |
| CUST096    | Meera Shah     |  28 | Male   | Monthly          | 2024-03-12       | 2026-08-18    |             8 |             6 |         1 | 26-35    |
| CUST097    | Kavya Mistry   |  36 | Female | Quarterly        | 2024-08-06       | 2026-11-09    |            14 |             9 |         0 | 36-45    |
| CUST098    | Aditi Kapoor   |  70 | Female | Quarterly        | 2025-03-15       | 2026-12-05    |             9 |             7 |         0 | 56+      |
| CUST099    | Karan Sharma   |  27 | Male   | Monthly          | 2026-06-26       | 2026-10-30    |            17 |             7 |         0 | 26-35    |
| CUST100    | Aanya Shah     |  51 | Female | Yearly           | 2026-03-02       | 2026-11-27    |            27 |             8 |         0 | 46-55    |
+------------+----------------+-----+--------+------------------+------------------+---------------+---------------+---------------+-----------+----------+

-- 1. Active vs churned customers by Subscription Type
SELECT SubscriptionType,
 SUM(CASE WHEN IsChurned=0 THEN 1 ELSE 0 END) AS ActiveCustomers,
 SUM(CASE WHEN IsChurned=1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
 COUNT(*) AS TotalCustomers
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType;

+------------------+-----------------+------------------+----------------+
| SubscriptionType | ActiveCustomers | ChurnedCustomers | TotalCustomers |
+------------------+-----------------+------------------+----------------+
| Yearly           |              16 |                1 |             17 |
| Monthly          |              30 |               21 |             51 |
| Quarterly        |              27 |                5 |             32 |
+------------------+-----------------+------------------+----------------+

-- 2. Average feedback by Subscription Type and Gender
SELECT SubscriptionType, Gender, ROUND(AVG(FeedbackScore),2) AS AverageFeedbackScore
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType, Gender
ORDER BY SubscriptionType, Gender;

+------------------+--------+----------------------+
| SubscriptionType | Gender | AverageFeedbackScore |
+------------------+--------+----------------------+
| Monthly          | Female |                 5.72 |
| Monthly          | Male   |                 5.40 |
| Monthly          | Other  |                 5.50 |
| Quarterly        | Female |                 6.62 |
| Quarterly        | Male   |                 7.00 |
| Quarterly        | Other  |                 7.00 |
| Yearly           | Female |                 7.38 |
| Yearly           | Male   |                 5.63 |
| Yearly           | Other  |                 5.00 |
+------------------+--------+----------------------+

-- 3. Customers with fewer than 5 sessions AND feedback below 5
SELECT CustomerID,Name,TotalSessions,FeedbackScore,IsChurned
FROM CustomerSubscriptionsDB WHERE TotalSessions<5 AND FeedbackScore<5;

+------------+---------------+---------------+---------------+-----------+
| CustomerID | Name          | TotalSessions | FeedbackScore | IsChurned |
+------------+---------------+---------------+---------------+-----------+
| CUST011    | Vivaan Pillai |             0 |             3 |         1 |
| CUST019    | Mira Pillai   |             0 |             3 |         0 |
| CUST029    | Kavya Patel   |             2 |             4 |         1 |
| CUST050    | Neha Gupta    |             0 |             3 |         0 |
| CUST053    | Isha Sharma   |             0 |             3 |         1 |
| CUST057    | Rahul Gupta   |             1 |             3 |         1 |
| CUST062    | Meera Mehta   |             0 |             4 |         1 |
| CUST070    | Rahul Trivedi |             3 |             4 |         0 |
| CUST084    | Aditya Nair   |             4 |             4 |         1 |
| CUST087    | Karan Verma   |             0 |             4 |         0 |
| CUST093    | Aarav Verma   |             2 |             3 |         1 |
+------------+---------------+---------------+---------------+-----------+

-- 4. Customers who have not logged in for the past 60 days
SELECT CustomerID,Name,LastLoginDate,DATEDIFF(CURDATE(),LastLoginDate) AS DaysSinceLastLogin
FROM CustomerSubscriptionsDB
WHERE LastLoginDate < DATE_SUB(CURDATE(),INTERVAL 60 DAY);

+------------+---------------+---------------+--------------------+
| CustomerID | Name          | LastLoginDate | DaysSinceLastLogin |
+------------+---------------+---------------+--------------------+
| CUST007    | Krish Gupta   | 2026-07-01    |                169 |
| CUST011    | Vivaan Pillai | 2026-08-09    |                130 |
| CUST012    | Arjun Rao     | 2026-10-13    |                 65 |
| CUST014    | Diya Singh    | 2026-08-02    |                137 |
| CUST015    | Anaya Shah    | 2026-09-13    |                 95 |
| CUST016    | Mira Patel    | 2026-07-27    |                143 |
| CUST018    | Sai Singh     | 2026-08-28    |                111 |
| CUST021    | Meera Patel   | 2026-08-22    |                117 |
| CUST028    | Nisha Joshi   | 2026-09-04    |                104 |
| CUST029    | Kavya Patel   | 2026-10-03    |                 75 |
| CUST031    | Riya Singh    | 2026-09-10    |                 98 |
| CUST043    | Aarav Pillai  | 2026-08-24    |                115 |
| CUST053    | Isha Sharma   | 2026-07-26    |                144 |
| CUST057    | Rahul Gupta   | 2026-09-11    |                 97 |
| CUST058    | Priya Nair    | 2026-09-12    |                 96 |
| CUST059    | Vivaan Mistry | 2026-09-26    |                 82 |
| CUST062    | Meera Mehta   | 2026-09-03    |                105 |
| CUST063    | Vivaan Iyer   | 2026-08-25    |                114 |
| CUST065    | Riya Patel    | 2026-07-21    |                149 |
| CUST077    | Anaya Joshi   | 2026-06-23    |                177 |
| CUST080    | Priya Kapoor  | 2026-09-10    |                 98 |
| CUST084    | Aditya Nair   | 2026-09-26    |                 82 |
| CUST086    | Aditya Nair   | 2026-08-18    |                121 |
| CUST096    | Meera Shah    | 2026-08-18    |                121 |
+------------+---------------+---------------+--------------------+

-- 5. Churn rate by Subscription Type
SELECT SubscriptionType,COUNT(*) AS TotalCustomers,SUM(IsChurned) AS ChurnedCustomers,
 ROUND(100.0*SUM(IsChurned)/COUNT(*),2) AS ChurnRatePercent
FROM CustomerSubscriptionsDB GROUP BY SubscriptionType;

+------------------+----------------+------------------+------------------+
| SubscriptionType | TotalCustomers | ChurnedCustomers | ChurnRatePercent |
+------------------+----------------+------------------+------------------+
| Yearly           |             17 |                1 |             5.88 |
| Monthly          |             51 |               21 |            41.18 |
| Quarterly        |             32 |                5 |            15.63 |
+------------------+----------------+------------------+------------------+

-- 6. Top 10 longest subscriptions (earliest start date)
SELECT CustomerID,Name,SubscriptionType,SubscriptionDate,
 DATEDIFF(CURDATE(),SubscriptionDate) AS SubscriptionDays
FROM CustomerSubscriptionsDB ORDER BY SubscriptionDate ASC LIMIT 10;

+------------+--------------+------------------+------------------+------------------+
| CustomerID | Name         | SubscriptionType | SubscriptionDate | SubscriptionDays |
+------------+--------------+------------------+------------------+------------------+
| CUST018    | Sai Singh    | Monthly          | 2024-01-07       |             1075 |
| CUST077    | Anaya Joshi  | Quarterly        | 2024-02-08       |             1043 |
| CUST050    | Neha Gupta   | Monthly          | 2024-03-10       |             1012 |
| CUST096    | Meera Shah   | Monthly          | 2024-03-12       |             1010 |
| CUST080    | Priya Kapoor | Yearly           | 2024-03-19       |             1003 |
| CUST030    | Neha Shah    | Monthly          | 2024-03-27       |              995 |
| CUST012    | Arjun Rao    | Monthly          | 2024-04-06       |              985 |
| CUST026    | Aarav Mehta  | Monthly          | 2024-04-07       |              984 |
| CUST034    | Aditi Pillai | Monthly          | 2024-04-11       |              980 |
| CUST060    | Aditi Kapoor | Quarterly        | 2024-05-26       |              935 |
+------------+--------------+------------------+------------------+------------------+

-- 7. Age-group-wise churn analysis
SELECT AgeGroup,COUNT(*) AS TotalCustomers,SUM(IsChurned) AS ChurnedCustomers,
 ROUND(100.0*SUM(IsChurned)/COUNT(*),2) AS ChurnRatePercent
FROM CustomerSubscriptionsDB GROUP BY AgeGroup
ORDER BY FIELD(AgeGroup,'18-25','26-35','36-45','46-55','56+');

+----------+----------------+------------------+------------------+
| AgeGroup | TotalCustomers | ChurnedCustomers | ChurnRatePercent |
+----------+----------------+------------------+------------------+
| 18-25    |              8 |                2 |            25.00 |
| 26-35    |             26 |                9 |            34.62 |
| 36-45    |             14 |                3 |            21.43 |
| 46-55    |             16 |                3 |            18.75 |
| 56+      |             36 |               10 |            27.78 |
+----------+----------------+------------------+------------------+
