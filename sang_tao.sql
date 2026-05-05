USE `session10`;
CREATE TABLE `Records_North`(
	`Record_ID` INT PRIMARY KEY,
    `Patient_Name` VARCHAR(100),
    `Diagnosis` TEXT,
    `Record_Date` DATE
);

CREATE TABLE `Records_South`(
	`Record_ID` INT PRIMARY KEY,
    `Patient_Name` VARCHAR(100),
    `Diagnosis` TEXT,
    `Record_Date` DATE
);

INSERT INTO  `Records_North`
VALUES
	(1, 'Nguyen Van A', 'Flu', '2026-04-28');

INSERT INTO  `records_south`
VALUES
	(1, 'Le Thi B', 'Cold', '2026-04-28');


CREATE OR REPLACE VIEW `National_Record_View2` AS
SELECT 
	`Record_ID`,
    `Patient_Name`,
    `Diagnosis`,
    `Record_Date`,
    'North' AS `Branch_Name`
FROM `records_north`

UNION 

SELECT 
	`Record_ID`,
    `Patient_Name`,
    `Diagnosis`,
    `Record_Date`,
    'South' AS `Branch_Name`
FROM `records_south`;

CREATE OR REPLACE VIEW `National_Record_View` AS
SELECT 
	`Record_ID`,
    `Patient_Name`,
    `Diagnosis`,
    `Record_Date`,
    'North' AS `Branch_Name`
FROM `records_north`

UNION ALL 


SELECT 
	`Record_ID`,
    `Patient_Name`,
    `Diagnosis`,
    `Record_Date`,
    'South' AS `Branch_Name`
FROM `records_south`;


SELECT *  FROM `National_Record_View`;

-- KHI DÙNG UNION ALL THÌ SẼ
-- giữ nguyên toàn bộ dữ liệu
-- không loại trùng
-- NẾU DÙNG UNION: 
-- DB sẽ loại bỏ dòng trùng hoàn toàn
-- chỉ xóa nếu tất cả cột giống nhau
-- khác Patient_Name → vẫn giữ

-- UNION ALL:
-- giữ nguyên dữ liệu
-- có thể trùng ID
-- UNION:
-- loại bỏ dòng trùng hoàn toàn
-- nhưng không giải quyết “trùng ID khác nội dung”