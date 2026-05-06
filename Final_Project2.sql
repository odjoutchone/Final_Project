-- --------------------------------------------------------------------------------
-- Name: Odjoutchone Sylvestre TOKOU
-- Class: IT-112
-- Abstract: Final Project 
-- --------------------------------------------------------------------------------
-- Options
-- --------------------------------------------------------------------------------
USE Final_Project;
SET NOCOUNT ON;

-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- Drop Tables
-- --------------------------------------------------------------------------------
IF OBJECT_ID('TVisits')          IS NOT NULL DROP TABLE TVisits;
IF OBJECT_ID('TPatients')        IS NOT NULL DROP TABLE TPatients;
IF OBJECT_ID('TRandomCodes')     IS NOT NULL DROP TABLE TRandomCodes;
IF OBJECT_ID('TDrugKits')        IS NOT NULL DROP TABLE TDrugKits;
IF OBJECT_ID('TSites')           IS NOT NULL DROP TABLE TSites;
IF OBJECT_ID('TStudies')         IS NOT NULL DROP TABLE TStudies;



-- --------------------------------------------------------------------------------
-- Drop Views
-- --------------------------------------------------------------------------------
IF OBJECT_ID('vPatients')                IS NOT NULL DROP VIEW vPatients;
IF OBJECT_ID('vRandomizedPatients')      IS NOT NULL DROP VIEW vRandomizedPatients;
IF OBJECT_ID('vRandomCodes')             IS NOT NULL DROP VIEW vRandomCodes;
IF OBJECT_ID('vAvailableRandomCodes')    IS NOT NULL DROP VIEW vAvailableRandomCodes;
IF OBJECT_ID('vVisits')                  IS NOT NULL DROP VIEW vVisits;
IF OBJECT_ID('vDrugKits')                IS NOT NULL DROP VIEW vDrugKits;
IF OBJECT_ID('vAvailableDrugKits')       IS NOT NULL DROP VIEW vAvailableDrugKits;
IF OBJECT_ID('vWithdrawals')             IS NOT NULL DROP VIEW vWithdrawals;

-- --------------------------------------------------------------------------------
-- Drop Procedures
-- --------------------------------------------------------------------------------
IF OBJECT_ID('uspScreenPatient')        IS NOT NULL DROP PROCEDURE uspScreenPatient;
IF OBJECT_ID('uspRandomizePatient')     IS NOT NULL DROP PROCEDURE uspRandomizePatient;
IF OBJECT_ID('uspWithdrawPatient')      IS NOT NULL DROP PROCEDURE uspWithdrawPatient;

-- --------------------------------------------------------------------------------
-- Drop Functions
-- --------------------------------------------------------------------------------
IF OBJECT_ID('fnGetStudyID')          IS NOT NULL DROP FUNCTION fnGetStudyID;

-- --------------------------------------------------------------------------------
-- 2.Create a single SQL script with the tables, PK’s, FK’s, inserts for the data 
-- provided in the Excel spreadsheet and the following views and stored procedures,
-- at a minimum. (The following views are for you to use in your stored procedures.)
-- --------------------------------------------------------------------------------
-- --------------------------------------------------------------------------------
-- Step #1: Create Tables
-- --------------------------------------------------------------------------------

CREATE TABLE TStudies (
    intStudyID INTEGER           NOT NULL,
    strStudyName VARCHAR(10)     NOT NULL,
    CONSTRAINT TStudies_PK PRIMARY KEY (intStudyID)
);

CREATE TABLE TSites (
    intSiteID INTEGER         NOT NULL,
    intSiteNumber INTEGER     NOT NULL,
    strName VARCHAR(100)      NOT NULL,
    strAddress VARCHAR(100)   NOT NULL,
    strCity VARCHAR(50)       NOT NULL,
    strState VARCHAR(50)      NOT NULL,
    strZip VARCHAR(10)        NOT NULL,
    strPhone VARCHAR(20)      NOT NULL,
    intStudyID INTEGER        NOT NULL,
    CONSTRAINT TSites_PK PRIMARY KEY (intSiteID),
    CONSTRAINT TSites_Studies_FK FOREIGN KEY (intStudyID) 
        REFERENCES TStudies(intStudyID)
);

CREATE TABLE TRandomCodes (
    intRandomCodeID INTEGER       NOT NULL,
    intRandomCode INTEGER         NOT NULL,
    intStudyID INTEGER            NOT NULL,
    strTreatment CHAR(1)          NOT NULL,
    blnAvailable CHAR(1)          NOT NULL,
    CONSTRAINT TRandomCodes_PK PRIMARY KEY (intRandomCodeID),
    CONSTRAINT TRandomCodes_Studies_FK FOREIGN KEY (intStudyID) 
        REFERENCES TStudies(intStudyID)
);

CREATE TABLE TPatients (
    intPatientID INTEGER IDENTITY        NOT NULL,
    intPatientNumber INTEGER             NOT NULL,
    intSiteID INTEGER                    NOT NULL,
    dtmDOB DATE                          NOT NULL,
    strGender VARCHAR(20)                NOT NULL,
    intWeight INTEGER                    NOT NULL,
    intRandomCodeID INTEGER              NULL,   
    CONSTRAINT TPatients_PK PRIMARY KEY (intPatientID),
    CONSTRAINT TPatients_Sites_FK FOREIGN KEY (intSiteID) 
        REFERENCES TSites(intSiteID),
    CONSTRAINT TPatients_RandomCodes_FK FOREIGN KEY (intRandomCodeID) 
        REFERENCES TRandomCodes(intRandomCodeID)
);

CREATE TABLE TVisits (
    intVisitID INTEGER IDENTITY         NOT NULL,
    intPatientID INTEGER                NOT NULL,
    dtmVisit DATE                       NOT NULL,
    intVisitTypeID INTEGER              NOT NULL,
    strWithdrawReason VARCHAR(100)      NULL,  
    CONSTRAINT TVisits_PK PRIMARY KEY (intVisitID),
    CONSTRAINT TVisits_Patients_FK FOREIGN KEY (intPatientID) 
        REFERENCES TPatients(intPatientID)
);

CREATE TABLE TDrugKits (
    intDrugKitID INTEGER          NOT NULL,
    intDrugKitNumber INTEGER      NOT NULL,
    intSiteID INTEGER             NOT NULL,
    strTreatment CHAR(1)          NOT NULL,
    intVisitID INTEGER            NULL,   
    CONSTRAINT TDrugKits_PK PRIMARY KEY (intDrugKitID),
    CONSTRAINT TDrugKits_Sites_FK FOREIGN KEY (intSiteID) 
        REFERENCES TSites(intSiteID)
);
-- --------------------------------------------------------------------------------
-- Step #2: Insert Sample Data
-- --------------------------------------------------------------------------------
INSERT INTO TStudies VALUES 
(1,'12345'),(2,'54321');

INSERT INTO TSites VALUES
(1,101,'Site1','Addr1','City1','OH','45001','1111111111',1),
(2,102,'Site2','Addr2','City2','OH','45002','2222222222',1),
(3,103,'Site3','Addr3','City3','OH','45003','3333333333',1),
(4,201,'Site4','Addr4','City4','KY','45004','4444444444',2),
(5,202,'Site5','Addr5','City5','KY','45005','5555555555',2),
(6,203,'Site6','Addr6','City6','KY','45006','6666666666',2);

INSERT INTO TRandomCodes (intRandomCodeID, intRandomCode, intStudyID, strTreatment, blnAvailable)
VALUES
-- =========================
-- Study 12345 (StudyID = 1)
-- =========================
(1,1000,1,'A','T'),
(2,1001,1,'P','T'),
(3,1002,1,'A','T'),
(4,1003,1,'P','T'),
(5,1004,1,'P','T'),
(6,1005,1,'A','T'),
(7,1006,1,'A','T'),
(8,1007,1,'P','T'),
(9,1008,1,'A','T'),
(10,1009,1,'P','T'),
(11,1010,1,'P','T'),
(12,1011,1,'A','T'),
(13,1012,1,'P','T'),
(14,1013,1,'A','T'),
(15,1014,1,'A','T'),
(16,1015,1,'A','T'),
(17,1016,1,'P','T'),
(18,1017,1,'P','T'),
(19,1018,1,'A','T'),
(20,1019,1,'P','T'),

-- =========================
-- Study 54321 (StudyID = 2)
-- =========================
(21,5000,2,'A','T'),
(22,5001,2,'A','T'),
(23,5002,2,'A','T'),
(24,5003,2,'A','T'),
(25,5004,2,'A','T'),
(26,5005,2,'A','T'),
(27,5006,2,'A','T'),
(28,5007,2,'A','T'),
(29,5008,2,'A','T'),
(30,5009,2,'A','T'),

(31,5010,2,'P','T'),
(32,5011,2,'P','T'),
(33,5012,2,'P','T'),
(34,5013,2,'P','T'),
(35,5014,2,'P','T'),
(36,5015,2,'P','T'),
(37,5016,2,'P','T'),
(38,5017,2,'P','T'),
(39,5018,2,'P','T'),
(40,5019,2,'P','T');

INSERT INTO TDrugKits 
(intDrugKitID, intDrugKitNumber, intSiteID, strTreatment, intVisitID)
VALUES
(5,10002,1,'A',NULL),
(6,10003,1,'P',NULL),
(7,10004,1,'A',NULL),
(8,10005,1,'P',NULL),

(9,20002,4,'A',NULL),
(10,20003,4,'P',NULL),
(11,20004,4,'A',NULL),
(12,20005,4,'P',NULL);

-- --------------------------------------------------------------------------------
-- 2.Create the view that will show all patients at all sites for both studies.
-- You can do this together or 1 view for each study.
-- --------------------------------------------------------------------------------

GO
CREATE VIEW vPatients AS
SELECT p.intPatientID, p.intPatientNumber, s.intSiteNumber, s.intStudyID
FROM TPatients p JOIN TSites s ON p.intSiteID = s.intSiteID;
GO
-- --------------------------------------------------------------------------------
-- 3.Create the view that will show all randomized patients, their site
-- and their treatment for both studies. You can do this together or 
-- 1 view for each study.
-- --------------------------------------------------------------------------------

GO
CREATE OR ALTER VIEW vRandomizedPatients AS
SELECT 
    p.intPatientID,
    p.intPatientNumber,
    r.strTreatment,
    s.intSiteNumber
FROM TPatients p
JOIN TRandomCodes r 
    ON p.intRandomCodeID = r.intRandomCodeID
JOIN TSites s 
    ON p.intSiteID = s.intSiteID
WHERE p.intRandomCodeID IS NOT NULL;
GO

CREATE OR ALTER VIEW vRandomizedPatientsDetailed AS
SELECT 
    p.intPatientID,
    p.intPatientNumber,
    s.intSiteNumber,
    s.intStudyID,
    r.strTreatment,
    v.dtmVisit AS RandomizationDate
FROM TPatients p
JOIN TRandomCodes r ON p.intRandomCodeID = r.intRandomCodeID
JOIN TSites s ON p.intSiteID = s.intSiteID
JOIN TVisits v ON p.intPatientID = v.intPatientID
WHERE v.intVisitTypeID = 2;
GO

-- --------------------------------------------------------------------------------
-- 4.Create the view that will show the next available random codes (MIN) for both studies.
-- This should be 2 separate views as the first study only gets the next ID and the second
-- study needs the next ID for each treatment.
-- --------------------------------------------------------------------------------
GO
CREATE VIEW vRandomCodes AS
SELECT * FROM TRandomCodes;
GO

GO
CREATE OR ALTER VIEW vAvailableRandomCodes AS
SELECT 
    intStudyID,
    MIN(intRandomCodeID) AS NextCode
FROM TRandomCodes
WHERE blnAvailable = 'T'
GROUP BY intStudyID;
GO
-- --------------------------------------------------------------------------------
-- 5.Create the view that will show all available drug at all sites for both studies.
-- You can do this together or 1 view for each study.
-- --------------------------------------------------------------------------------
GO
CREATE VIEW vVisits AS SELECT * FROM TVisits;
GO

GO
CREATE VIEW vDrugKits AS SELECT * FROM TDrugKits;
GO

GO
CREATE VIEW vAvailableDrugKits AS
SELECT 
    intDrugKitID,
    intDrugKitNumber,
    intSiteID,
    strTreatment,
    intVisitID
FROM TDrugKits
WHERE intVisitID IS NULL;
GO

-- --------------------------------------------------------------------------------
-- 6.Create the view that will show all withdrawn patients, their site, withdrawal
-- date and withdrawal reason for both studies.
-- --------------------------------------------------------------------------------

GO
CREATE VIEW vWithdrawals AS
SELECT intPatientID, dtmVisit, strWithdrawReason
FROM TVisits WHERE strWithdrawReason IS NOT NULL;
GO

-- Study 1
CREATE OR ALTER VIEW vAvailableRandomCodes_Study1 AS
SELECT MIN(intRandomCodeID) AS NextCode
FROM TRandomCodes
WHERE intStudyID = 1 AND blnAvailable = 'T';
GO

-- Study 2
CREATE OR ALTER VIEW vAvailableRandomCodes_Study2 AS
SELECT strTreatment, MIN(intRandomCodeID) AS NextCode
FROM TRandomCodes
WHERE intStudyID = 2 AND blnAvailable = 'T'
GROUP BY strTreatment;
GO

CREATE OR ALTER VIEW vWithdrawnPatients AS
SELECT 
    p.intPatientID,
    p.intPatientNumber,
    s.intSiteNumber,
    s.intStudyID,
    v.dtmVisit AS WithdrawalDate,
    v.strWithdrawReason
FROM TPatients p
JOIN TVisits v ON p.intPatientID = v.intPatientID
JOIN TSites s ON p.intSiteID = s.intSiteID
WHERE v.intVisitTypeID = 3;
GO


-- --------------------------------------------------------------------------------
-- 7.Create other views and functions as needed. Put as much as possible into views 
-- and functions so you are pulling from them instead of from tables.
-- --------------------------------------------------------------------------------

CREATE FUNCTION fnGetStudyID(@PatientID INT)
RETURNS INT
AS
BEGIN
    DECLARE @StudyID INT;
    SELECT @StudyID = s.intStudyID
    FROM TPatients p JOIN TSites s ON p.intSiteID = s.intSiteID
    WHERE p.intPatientID = @PatientID;
    RETURN @StudyID;
END;
GO
-- --------------------------------------------------------------------------------
-- 8.Create the stored procedure(s) that will screen a patient for both studies. 
-- You can do this together or 1 for each study.
-- --------------------------------------------------------------------------------

CREATE PROCEDURE uspScreenPatient
 @intPatientID INT OUTPUT,
 @intPatientNumber INT,
 @intSiteNumber INT,
 @dtmDOB DATE,
 @strGender VARCHAR(20),
 @intWeight INT,
 @dtmVisit DATE
AS
BEGIN
    DECLARE @SiteID INT;

    SELECT @SiteID = intSiteID FROM TSites WHERE intSiteNumber=@intSiteNumber;

    INSERT INTO TPatients (intPatientNumber,intSiteID,dtmDOB,strGender,intWeight)
    VALUES (@intPatientNumber,@SiteID,@dtmDOB,@strGender,@intWeight);

    SET @intPatientID = SCOPE_IDENTITY();

    INSERT INTO TVisits VALUES (@intPatientID,@dtmVisit,1,NULL);
END;
GO

-- --------------------------------------------------------------------------------
-- 9.Create the stored procedure(s) that will withdraw a patient for both studies.
--   You can do this together or 1 for each study. Remember a patient can go from 
-- Screening Visit to Withdrawal without being randomized. This will be up to the Doctor.
-- Your code just has to be able to do it.
-- --------------------------------------------------------------------------------
GO
CREATE OR ALTER PROCEDURE uspWithdrawPatient
 @intPatientID INT,
 @dtmVisit DATE,
 @strWithdrawReason VARCHAR(50)
AS
BEGIN
    DECLARE @LastVisit DATE

    SELECT @LastVisit = MAX(dtmVisit)
    FROM TVisits 
    WHERE intPatientID = @intPatientID

    IF @dtmVisit < @LastVisit
    BEGIN
        RAISERROR('Invalid withdrawal date',16,1)
        RETURN
    END

    INSERT INTO TVisits (intPatientID, dtmVisit, intVisitTypeID, strWithdrawReason)
    VALUES (@intPatientID, @dtmVisit, 3, @strWithdrawReason)
END
GO

-- --------------------------------------------------------------------------------
-- 10.	Create the stored procedure(s) that will randomize a patient for both studies.
-- You can do this together or 1 for each study.
-- 1.This will include a stored procedure for obtaining a random code as well as a drug kit.
-- --------------------------------------------------------------------------------

CREATE OR ALTER PROCEDURE uspRandomizePatient
    @intPatientID INT,
    @dtmVisit DATE
AS
BEGIN
    DECLARE @StudyID INT,
            @RandomCodeID INT,
            @Treatment CHAR(1),
            @VisitID INT,
            @DrugKitID INT,
            @A INT,
            @P INT;

    SELECT @StudyID = dbo.fnGetStudyID(@intPatientID);

    IF @StudyID = 1
    BEGIN
        SELECT TOP 1 @RandomCodeID = intRandomCodeID
        FROM TRandomCodes
        WHERE intStudyID = 1
          AND blnAvailable = 'T'
        ORDER BY intRandomCodeID;
    END
    ELSE
    BEGIN
        SELECT @A = COUNT(*)
        FROM TPatients p
        JOIN TRandomCodes r
            ON p.intRandomCodeID = r.intRandomCodeID
        WHERE r.strTreatment = 'A'
          AND r.intStudyID = 2;

        SELECT @P = COUNT(*)
        FROM TPatients p
        JOIN TRandomCodes r
            ON p.intRandomCodeID = r.intRandomCodeID
        WHERE r.strTreatment = 'P'
          AND r.intStudyID = 2;

        IF @A - @P >= 2
            SET @Treatment = 'P';
        ELSE IF @P - @A >= 2
            SET @Treatment = 'A';
        ELSE
            SET @Treatment = CASE WHEN RAND() <= 0.5 THEN 'A' ELSE 'P' END;

        SELECT TOP 1 @RandomCodeID = intRandomCodeID
        FROM TRandomCodes
        WHERE intStudyID = 2
          AND strTreatment = @Treatment
          AND blnAvailable = 'T'
        ORDER BY intRandomCodeID;
    END

    UPDATE TRandomCodes
    SET blnAvailable = 'F'
    WHERE intRandomCodeID = @RandomCodeID;

    UPDATE TPatients
    SET intRandomCodeID = @RandomCodeID
    WHERE intPatientID = @intPatientID;

    INSERT INTO TVisits (intPatientID, dtmVisit, intVisitTypeID, strWithdrawReason)
    VALUES (@intPatientID, @dtmVisit, 2, NULL);

    SELECT TOP 1 @VisitID = intVisitID
    FROM TVisits
    WHERE intPatientID = @intPatientID
    ORDER BY intVisitID DESC;

    SELECT TOP 1 @DrugKitID = intDrugKitID
    FROM TDrugKits
    WHERE strTreatment = (
            SELECT strTreatment
            FROM TRandomCodes
            WHERE intRandomCodeID = @RandomCodeID
          )
      AND intSiteID = (
            SELECT intSiteID
            FROM TPatients
            WHERE intPatientID = @intPatientID
          )
      AND intVisitID IS NULL
    ORDER BY intDrugKitNumber;

    UPDATE TDrugKits
    SET intVisitID = @VisitID
    WHERE intDrugKitID = @DrugKitID;
END;
GO