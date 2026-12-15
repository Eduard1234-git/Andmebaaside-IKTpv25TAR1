USE AdventureWorksDW2019;
GO

/* ---------- Harjutus 1: tabelid ja ridade arv ---------- */
SELECT COUNT(*) AS Ridu FROM dbo.DimEmployee;
SELECT COUNT(*) AS Ridu FROM dbo.ProspectiveBuyer;

SELECT TOP 10 EmployeeKey, FirstName, LastName, Gender, BaseRate, DepartmentName
FROM dbo.DimEmployee;
GO

/* ---------- Harjutus 2: päring ilma indeksita (Ctrl + M enne!) ---------- */
SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;
GO

/* ---------- Harjutus 3: indeks BaseRate veerule ---------- */
CREATE INDEX IX_DimEmployee_BaseRate
ON dbo.DimEmployee (BaseRate ASC);
GO

-- harjutuse 2 päring uuesti
SELECT EmployeeKey, FirstName, LastName, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 20 AND BaseRate < 40;
GO

/* ---------- Harjutus 4: indeks graafiliselt ----------
   Object Explorer → AdventureWorksDW2019 → Tables → dbo.DimEmployee
   → Indexes (paremklõps) → New Index → Non-Clustered Index
   Nimi: IX_DimEmployee_DepartmentName_GUI, Unique EI, Add → DepartmentName → OK
   Sama koodiga oleks see:
   CREATE NONCLUSTERED INDEX IX_DimEmployee_DepartmentName_GUI
   ON dbo.DimEmployee (DepartmentName);
*/

/* ---------- Harjutus 5: tabeli indeksid ---------- */
EXECUTE sp_helpindex 'dbo.DimEmployee';
GO

/* ---------- Harjutus 6: kustuta indeks ---------- */
DROP INDEX IX_DimEmployee_DepartmentName_GUI ON dbo.DimEmployee;

EXECUTE sp_helpindex 'dbo.DimEmployee';
GO

/* ---------- Harjutus 7: Index Seek suures tabelis ---------- */
-- 1) ilma indeksita
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;
GO

-- 2) loo indeks
CREATE INDEX IX_FactInternetSales_SalesAmount
ON dbo.FactInternetSales (SalesAmount);
GO

-- 3) sama päring uuesti
SELECT SalesOrderNumber, SalesAmount
FROM dbo.FactInternetSales
WHERE SalesAmount BETWEEN 1000 AND 1001;
GO

/* ---------- Harjutus 8: primaarvõtme indeks ---------- */
EXECUTE sp_helpindex 'dbo.DimEmployee';

SELECT TOP 20 EmployeeKey, FirstName, LastName
FROM dbo.DimEmployee;
GO

/* ---------- Harjutus 9: teine klastreeritud indeks (oodatav VIGA) ---------- */
CREATE CLUSTERED INDEX IX_DimEmployee_LastName
ON dbo.DimEmployee (LastName);
GO

/* ---------- Harjutus 10: primaarvõtme indeksi kustutamine (oodatav VIGA) ---------- */
-- nimi harjutuse 8 sp_helpindex tulemusest
DROP INDEX PK_DimEmployee_EmployeeKey ON dbo.DimEmployee;
GO
-- Seejärel proovi Object Exploreris: indeks → paremklõps → Delete → OK

/* ---------- Harjutus 11: klastreeritud ühendindeks ---------- */
-- 1) vaata primaarvõtme nime
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';
GO

-- 2) eemalda primaarvõti (kui nimi on teine, asenda see sp_helpindex tulemusega)
ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;
GO

-- 3) loo klastreeritud ühendindeks
CREATE CLUSTERED INDEX IX_ProspectiveBuyer_Gender_YearlyIncome
ON dbo.ProspectiveBuyer (Gender DESC, YearlyIncome ASC);

SELECT TOP 20 ProspectiveBuyerKey, FirstName, Gender, YearlyIncome
FROM dbo.ProspectiveBuyer;
GO

-- 4) taasta algne olukord
DROP INDEX IX_ProspectiveBuyer_Gender_YearlyIncome ON dbo.ProspectiveBuyer;

ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);
GO

/* ---------- Harjutus 12: mitte-klastreeritud indeks ---------- */
CREATE NONCLUSTERED INDEX IX_DimEmployee_FirstName
ON dbo.DimEmployee (FirstName);

EXECUTE sp_helpindex 'dbo.DimEmployee';
GO

/* ---------- Harjutus 13: ProspectiveBuyer primaarvõtme indeks ---------- */
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';
GO
-- Object Explorer: dbo.ProspectiveBuyer → Keys ja Indexes → indeks → Properties → Unique

/* ---------- Harjutus 14: korduv võti (oodatav VIGA) ---------- */
BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;

INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');

SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;
GO

/* ---------- Harjutus 15: ilma unikaalse indeksita duplikaat läheb läbi ---------- */
ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey;
GO

BEGIN TRANSACTION;
SET IDENTITY_INSERT dbo.ProspectiveBuyer ON;

INSERT INTO dbo.ProspectiveBuyer (ProspectiveBuyerKey, FirstName, LastName)
VALUES (1, 'Mike', 'Sandoz');

SELECT ProspectiveBuyerKey, FirstName, LastName
FROM dbo.ProspectiveBuyer
WHERE ProspectiveBuyerKey = 1;

SET IDENTITY_INSERT dbo.ProspectiveBuyer OFF;
ROLLBACK TRANSACTION;
GO

-- taasta primaarvõti
ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT PK_ProspectiveBuyer_ProspectiveBuyerKey
PRIMARY KEY CLUSTERED (ProspectiveBuyerKey);
GO

/* ---------- Harjutus 16: unikaalne indeks duplikaatidega veerule ---------- */
-- 1) korduvad e-posti aadressid
SELECT EmailAddress, COUNT(*) AS Kordi
FROM dbo.DimEmployee
GROUP BY EmailAddress
HAVING COUNT(*) > 1;
GO

-- 2) proovi luua unikaalne indeks
CREATE UNIQUE NONCLUSTERED INDEX UIX_DimEmployee_EmailAddress
ON dbo.DimEmployee (EmailAddress);
GO

/* ---------- Harjutus 17: UNIQUE piirang loob indeksi ---------- */
ALTER TABLE dbo.ProspectiveBuyer
ADD CONSTRAINT UQ_ProspectiveBuyer_ProspectAlternateKey
UNIQUE NONCLUSTERED (ProspectAlternateKey);
GO

EXECUTE sp_helpconstraint 'dbo.ProspectiveBuyer';
EXECUTE sp_helpindex 'dbo.ProspectiveBuyer';
GO

-- Kui tuli duplikaadi viga, leia korduvad väärtused:
SELECT ProspectAlternateKey, COUNT(*) AS Kordi
FROM dbo.ProspectiveBuyer
GROUP BY ProspectAlternateKey
HAVING COUNT(*) > 1;
GO

/* ---------- Harjutus 18: IGNORE_DUP_KEY ---------- */
ALTER TABLE dbo.ProspectiveBuyer
DROP CONSTRAINT UQ_ProspectiveBuyer_ProspectAlternateKey;
GO

CREATE UNIQUE INDEX IX_ProspectiveBuyer_ProspectAlternateKey
ON dbo.ProspectiveBuyer (ProspectAlternateKey)
WITH (IGNORE_DUP_KEY = ON);
GO

BEGIN TRANSACTION;

INSERT INTO dbo.ProspectiveBuyer (ProspectAlternateKey, FirstName, LastName)
SELECT 'EE-001', 'Ann', 'Kask'
UNION ALL
SELECT TOP 1 ProspectAlternateKey, 'Mart', 'Tamm' FROM dbo.ProspectiveBuyer
UNION ALL
SELECT 'EE-003', 'Liis', 'Saar';

SELECT ProspectAlternateKey, FirstName, LastName
FROM dbo.ProspectiveBuyer
WHERE LastName IN ('Kask', 'Tamm', 'Saar');

ROLLBACK TRANSACTION;
GO

DROP INDEX IX_ProspectiveBuyer_ProspectAlternateKey ON dbo.ProspectiveBuyer;
GO

/* ---------- Harjutus 19: kontrolli BaseRate indeksit ---------- */
IF NOT EXISTS (SELECT 1 FROM sys.indexes
               WHERE name = 'IX_DimEmployee_BaseRate')
    CREATE NONCLUSTERED INDEX IX_DimEmployee_BaseRate
    ON dbo.DimEmployee (BaseRate ASC);

EXECUTE sp_helpindex 'dbo.DimEmployee';
GO

/* ---------- Harjutus 20: vahemikupäring ---------- */
SELECT EmployeeKey, BaseRate
FROM dbo.DimEmployee
WHERE BaseRate > 40 AND BaseRate < 80;
GO

/* ---------- Harjutus 21: UPDATE ja DELETE kasutavad indeksit ---------- */
BEGIN TRANSACTION;

UPDATE dbo.DimEmployee
SET BaseRate = BaseRate * 1.1
WHERE BaseRate > 100;

DELETE FROM dbo.ProspectiveBuyer
WHERE ProspectiveBuyerKey = 1;

ROLLBACK TRANSACTION;
GO


