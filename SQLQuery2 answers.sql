SELECT TOP (1000) [RecordID]
      ,[FirstName]
      ,[LastName]
      ,[FullName]
      ,[Age]
      ,[Gender]
      ,[Country]
      ,[Province]
      ,[SouthAfricanID]
      ,[CaseNumber]
      ,[CrimeType]
      ,[FinancialScore]
      ,[EstimatedFraudAmount_ZAR]
      ,[RiskLevel]
      ,[CaseStatus]
      ,[BankInvolved]
      ,[PreviousOffenses]
      ,[Arrested]
      ,[CrimeDate]
      ,[CourtDate]
      ,[InvestigatingOfficer]
      ,[StationCode]
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]

        ---question 1
        
        select * 
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];

        ---question 2

        select count (*) 
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];

        ---question 3

        select Province, count (*) as cases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        group by Province;

        ---question 4

        select *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        where CrimeType = 'Fraud' ;

        ---question 5

        select CrimeType, count(*)
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        Group By CrimeType;

        ---question 6

        select *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        where RiskLevel In ('High' , 'Critical');

        ---question 7

        select AVG(FinancialScore) as AVG_FinancialScore
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];

        ---question 8

        select Max( EstimatedFraudAmount_ZAR) as highest_fraud_amount
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];

        ---question 9

        SELECT TOP 10 *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        ORDER BY EstimatedFraudAmount_ZAR DESC;

        ---question 10

        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE Arrested = 'Yes'; 

        ---question 11

        SELECT Arrested, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY Arrested;

        ---question 12

       SELECT BankInvolved, COUNT(*) AS TotalCases
       FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
       GROUP BY BankInvolved;
       

        ---question 13

        SELECT Province, SUM(EstimatedFraudAmount_ZAR) AS TotalFraudAmount
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY Province;

        ---question 14

        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE Age > 50;

        ---question 15

        SELECT Province, AVG(Age) AS AverageAge
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY Province;


        ---question 16

        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE CrimeDate >= '2020-01-01';


        ---question 17

        SELECT COUNT(*) AS ConvictedCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE CaseStatus = 'Convicted';

        ---question 18

        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE PreviousOffenses > 3;

        ---question 19

        SELECT RiskLevel, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY RiskLevel;
         
        
        ----question 20

        SELECT SUM(EstimatedFraudAmount_ZAR) AS TotalFraudAmount
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];


       
       
       ---question 21

        SELECT TOP 1 Province, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY Province
        ORDER BY TotalCases DESC;

        ---question 22


        SELECT MIN(Age) AS YoungestAge
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];

       
       ---question 23

       SELECT MAX(Age) AS OldestAge
       FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE];
        

        ---question 24


        SELECT InvestigatingOfficer, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY InvestigatingOfficer;


        ---question 25


        SELECT CrimeType, AVG(EstimatedFraudAmount_ZAR) AS AverageFraudAmount
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY CrimeType;

        ---question 26


        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE Province = 'Gauteng';

        
        ---question 27

        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE CrimeType = 'Fraud'
        AND RiskLevel = 'High';


        ---question 28


        SELECT YEAR(CrimeDate) AS CrimeYear, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY YEAR(CrimeDate);


        ---question 29


        SELECT *
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        WHERE FinancialScore < 500;


        ---question 30


        SELECT TOP 1 CrimeType, COUNT(*) AS TotalCases
        FROM [SOUTH_AFRICA_CRIMINAL_DATABASE].[dbo].[south_africa_criminal_TABLE]
        GROUP BY CrimeType
        ORDER BY TotalCases DESC;