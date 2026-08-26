--PassengerId - A unique identifier for each passenger.
--Survived - This shows whether the passenger survived or not (0 = No, 1 = Yes).
--Pclass - A passenger's class (1 = 1st, 2 = 2nd, 3 = 3rd).
--Name - A passenger's name.
--Sex - A passenger's gender.
--Age - A passenger's age.
--SibSp - The number of siblings/spouses aboard.
--Parch - The number of parents/children aboard.
--Ticket - The ticket number.
--Fare - The fare paid for the ticket.
--Cabin - The cabin number.
--Embarked - The port of embarkation (C = Cherbourg, Q = Queenstown, S = Southampton).

--1)select and view whole data
SELECT * 
FROM Titanic;

--2)Filter and sort passengers having age geater than 18

SELECT PassengerId,Name , Age, Sex, Survived
FROM Titanic
WHERE Age > 18
ORDER BY Age DESC;

--3)Aggregate functions :Finding the average age and  max and min fare

SELECT AVG(Age) AS AvgAge, MAX(Fare) AS MaxFare, Min(Fare) AS MinFare
FROM Titanic;

--4)Group by and Count :No of Passengers and average fare for each Pclass(passanger) 

SELECT Pclass, COUNT(*) AS NumPassengers, AVG(Fare) AS AvgFare
FROM Titanic
GROUP BY Pclass
--order by 1,3;
order by 2;

--5)Group By :  finding the percentage of survivors in each gender
SELECT Sex,COUNT(*) AS GenderCount,SUM(Survived) AS NumSurvivors,AVG(CAST(Survived AS FLOAT)) * 100 AS SurvivalPercentage
FROM Titanic
GROUP BY Sex;


--6)Group By : Calculate family size (SibSp + Parch) and count passengers in each family size group
SELECT (SibSp + Parch) AS FamilySize, COUNT(*) AS NumPassengers
FROM Titanic
GROUP BY (SibSp + Parch)
order by FamilySize

--7)Find Pclass with passengers whose age information is missing
SELECT Pclass, COUNT(*) AS NumPassengers
FROM Titanic
WHERE Age IS NULL
GROUP BY Pclass
--HAVING COUNT(*)> 0;

--8)Count male and female passengers
SELECT Sex, COUNT(*) AS Gender_Count
FROM Titanic
GROUP BY Sex;

--8)propertion of male and female passengers 
SELECT Sex,COUNT(*) AS NumPassengers,CAST(COUNT(*) AS FLOAT) / (SELECT COUNT(*) FROM Titanic) *100 AS Proportion
FROM Titanic
GROUP BY Sex;

--9)Pclass with the highest average fare
SELECT Pclass,Max(Fare) as HighestFare, AVG(Fare) AS AvgFare,Min(Fare) as LowestFare
FROM Titanic
GROUP BY Pclass
ORDER BY Pclass

--10)Average age for each unique 'Pclass'
SELECT Pclass, Max(Age) AS max_age,AVG(Age) AS Avg_Age,MIN(Age) as Min_Age
FROM Titanic
GROUP BY Pclass;

--11)Count the number of 'Pclass' values
SELECT COUNT(DISTINCT Pclass) AS NumUniquePclass
FROM Titanic;

--12)total fare spent by passengers in each Pclass/Fare colleted through each passenger class:
SELECT Pclass, TotalFare
FROM (
    SELECT Pclass, SUM(Fare) AS TotalFare
    FROM Titanic
    GROUP BY Pclass
) AS FareSummary;


--13)Subquery :Finding the passenger with maximum age. 
SELECT *
FROM Titanic
WHERE Age IN (SELECT MAX(Age) FROM Titanic);

--14)Subquery :Finding the passenger with minimum age. 
SELECT *
FROM Titanic
WHERE Age IN (SELECT MIN(Age) FROM Titanic);

--15)Subquery & Union: Finding passengers with maximum and minimum age
SELECT *
FROM Titanic
WHERE Age IN (SELECT MAX(Age) FROM Titanic
              UNION
              SELECT MIN(Age) FROM Titanic);

--15)Subquery & Union: Finding passengers with maximum and minimum age
SELECT *
FROM Titanic
WHERE Age IN (SELECT MAX(Age) FROM Titanic where Sex = 'female'
              UNION
              SELECT MIN(Age) FROM Titanic where Sex = 'female');


--16)number of cabins for each passenger class
SELECT Pclass,COUNT(DISTINCT Cabin) AS TotalCabins
FROM Titanic
--WHERE Cabin IS NOT NULL
GROUP BY Pclass;


--17)Average survival rate of each passengers in each passenger class
SELECT Pclass,COUNT(*) AS TotalPassengers,SUM(Survived) AS TotalSurvivors,AVG(Survived) *100 AS Avg_SurvivalRate
FROM Titanic
GROUP BY Pclass
ORDER BY Avg_SurvivalRate DESC;


--18)Count total passengers and passengers with missing age
SELECT COUNT(*) AS TotalPassengers,
       SUM(CASE WHEN Age IS NULL THEN 1 
				ELSE 0 END) AS PassengersMissingAge
FROM Titanic;


--19)Case Statement : Categorize passengers as adults or children
SELECT Name, Age,
  CASE WHEN Age >= 50 THEN 'Senior Citizen'
	   WHEN Age >= 18 THEN 'Adult'
       WHEN Age < 18 THEN 'Teen'
       ELSE 'Unknown' END AS AgeCategory
FROM Titanic;


--20)Count passengers in each age category
SELECT AgeCategory, COUNT(*) AS NumPassengers
FROM (
    SELECT Name, Age,
      CASE WHEN Age >= 50 THEN 'Senior Citizen'
           WHEN Age >= 18 THEN 'Adult'
           WHEN Age < 18 THEN 'Child'
           ELSE 'Unknown' END AS AgeCategory
    FROM Titanic
) AS AgeCategorized
GROUP BY AgeCategory;


--21)Display the top 10 passengers who paid the highest fares
SELECT TOP 10 *
FROM Titanic
ORDER BY Fare DESC


--22)Grouping customers wrt their departure(starting point)

SELECT Embarked, COUNT(*) AS NumPassengers
FROM Titanic
GROUP BY Embarked
order by Embarked desc;


--23)Partition By : unique row number to each	pclass and sorting them on basis of fare
SELECT Pclass,Name, Age, Fare,
ROW_NUMBER() OVER (PARTITION BY Pclass ORDER BY Fare DESC) AS RowNum
FROM Titanic;

--24)CTE :Details of Females who suvived in Titanic
WITH FemaleSurvivors AS (
  SELECT *
  FROM Titanic
  WHERE Sex = 'female' AND Survived = 1
)
SELECT *
FROM FemaleSurvivors;


--25)Find passengers details with missing age values using a CTE
WITH MissingAge AS (
    SELECT *
    FROM Titanic
    WHERE Age IS NULL
)
SELECT PassengerId, Name, Pclass
FROM MissingAge ;

--26
drop view PassengerSummary
-- Create a view that selects specific columns from the Titanic table
CREATE VIEW PassengerSummary AS
SELECT PassengerId, Name, Pclass, Sex, Age
FROM Titanic;

 select *
 from PassengerSummary

 select
	PassengerId as [Titanic.PassengerId],
	Survived as [Titanic.Survived],
	Name as [Titanic.Name],
	Sex as [Titanic.Sex],
	Age as [Titanic.Age],
	SibSp as [Titanic.SibSp],
	Parch as [Titanic.Parch],
	Ticket as [Titanic.Ticket],
	Fare as [Titanic.Fare],
	Cabin as [Titanic.Cabin],
	Embarked as [Titanic.Embarked]
	From Titanic
	FOR JSON PATH,ROOT('TITANIC')
-------------------------   STORED PROCEDURE  ---------------------------

	SELECT * 
FROM Titanic;

create procedure test
as
select * 
from Titanic 


-- Execute the stored procedure
EXEC test

create procedure Temp_Passenger_data
AS





