-- --------------------------------------------------------------------------------
-- Name: Odjoutchone Sylvestre TOKOU
-- Class: IT-112
-- Abstract: Final Project 
-- --------------------------------------------------------------------------------
USE Final_Project;
SET NOCOUNT ON;
-- =================================================================================
-- QUESTION 11: CALLS
-- =================================================================================

DECLARE @P1 INT,@P2 INT,@P3 INT,@P4 INT,@P5 INT,@P6 INT,@P7 INT,@P8 INT,
        @P9 INT,@P10 INT,@P11 INT,@P12 INT,@P13 INT,@P14 INT,@P15 INT,@P16 INT;

EXEC uspScreenPatient @P1 OUTPUT,101001,101,'1970-01-01','Male',150,'2020-01-01';
EXEC uspScreenPatient @P2 OUTPUT,101002,101,'1971-01-01','Female',160,'2020-01-01';
EXEC uspScreenPatient @P3 OUTPUT,101003,102,'1972-01-01','Male',170,'2020-01-01';
EXEC uspScreenPatient @P4 OUTPUT,101004,102,'1973-01-01','Female',180,'2020-01-01';
EXEC uspScreenPatient @P5 OUTPUT,101005,103,'1974-01-01','Male',190,'2020-01-01';
EXEC uspScreenPatient @P6 OUTPUT,101006,103,'1975-01-01','Female',200,'2020-01-01';
EXEC uspScreenPatient @P7 OUTPUT,101007,101,'1976-01-01','Male',210,'2020-01-01';
EXEC uspScreenPatient @P8 OUTPUT,101008,102,'1977-01-01','Female',220,'2020-01-01';

EXEC uspScreenPatient @P9 OUTPUT,201001,201,'1970-01-01','Male',150,'2020-01-01';
EXEC uspScreenPatient @P10 OUTPUT,201002,201,'1971-01-01','Female',160,'2020-01-01';
EXEC uspScreenPatient @P11 OUTPUT,201003,202,'1972-01-01','Male',170,'2020-01-01';
EXEC uspScreenPatient @P12 OUTPUT,201004,202,'1973-01-01','Female',180,'2020-01-01';
EXEC uspScreenPatient @P13 OUTPUT,201005,203,'1974-01-01','Male',190,'2020-01-01';
EXEC uspScreenPatient @P14 OUTPUT,201006,203,'1975-01-01','Female',200,'2020-01-01';
EXEC uspScreenPatient @P15 OUTPUT,201007,201,'1976-01-01','Male',210,'2020-01-01';
EXEC uspScreenPatient @P16 OUTPUT,201008,202,'1977-01-01','Female',220,'2020-01-01';

EXEC uspRandomizePatient @P1,'2021-01-01';
EXEC uspRandomizePatient @P2,'2021-01-01';
EXEC uspRandomizePatient @P3,'2021-01-01';
EXEC uspRandomizePatient @P4,'2021-01-01';
EXEC uspRandomizePatient @P5,'2021-01-01';

EXEC uspRandomizePatient @P9,'2021-01-01';
EXEC uspRandomizePatient @P10,'2021-01-01';
EXEC uspRandomizePatient @P11,'2021-01-01';
EXEC uspRandomizePatient @P12,'2021-01-01';
EXEC uspRandomizePatient @P13,'2021-01-01';

EXEC uspWithdrawPatient @P1,'2022-01-01','Adverse event';
EXEC uspWithdrawPatient @P2,'2022-01-01','Adverse event';
EXEC uspWithdrawPatient @P6,'2022-01-01','Lost to follow-up';
EXEC uspWithdrawPatient @P7,'2022-01-01','Patient request';

EXEC uspWithdrawPatient @P9,'2022-01-01','Adverse event';
EXEC uspWithdrawPatient @P10,'2022-01-01','Adverse event';
EXEC uspWithdrawPatient @P14,'2022-01-01','Lost to follow-up';
EXEC uspWithdrawPatient @P15,'2022-01-01','Patient request';
GO