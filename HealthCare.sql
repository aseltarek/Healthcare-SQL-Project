SELECT *
FROM [dbo].[healthcare_dataset] ;
-- 1. Retrieve the names and genders of all patients
SELECT 
    Name, 
    Gender
FROM [dbo].[healthcare_dataset];


-- 2. Display all patients with blood type O+
SELECT *
FROM [dbo].[healthcare_dataset]
WHERE Blood_Type = 'O+';


-- 3. Count the number of patients in each blood type
SELECT 
    Blood_Type, 
    COUNT(*) AS NumPatients
FROM [dbo].[healthcare_dataset]
GROUP BY Blood_Type;


-- 4. List all distinct hospital names
SELECT DISTINCT 
    Hospital
FROM [dbo].[healthcare_dataset];


-- 5. Order patients by age from oldest to youngest
SELECT 
    Name, 
    Age
FROM [dbo].[healthcare_dataset]
ORDER BY Age DESC;


-- 6. Calculate the average billing amount for all admissions
SELECT 
    AVG(Billing_Amount) AS AvgBilling
FROM [dbo].[healthcare_dataset];


-- 7. Display patients admitted through 'Emergency'
SELECT *
FROM [dbo].[healthcare_dataset]
WHERE Admission_Type = 'Emergency';


-- 8. Count the number of cases handled by each doctor
SELECT 
    Doctor, 
    COUNT(*) AS NumCases
FROM [dbo].[healthcare_dataset]
GROUP BY Doctor;


-- 9. Show the doctor name and the hospital they work in
SELECT 
    Doctor, 
    Hospital
FROM [dbo].[healthcare_dataset];


-- 10. List patients whose test results are 'Abnormal'
SELECT *
FROM [dbo].[healthcare_dataset]
WHERE Test_Results = 'Abnormal';


-- 11. Display all patients treated in 'Cairo Hospital' using JOIN
SELECT 
    H.*
FROM [dbo].[healthcare_dataset] AS H
JOIN Hospitals AS HS
    ON H.Hospital = HS.Name
WHERE HS.Name = 'Cairo Hospital';


-- 12. Calculate the total billing amount per hospital
SELECT 
    Hospital, 
    SUM(Billing_Amount) AS TotalBilling
FROM [dbo].[healthcare_dataset]
GROUP BY Hospital;


-- 13. List the patients who stayed more than 5 days in the hospital
SELECT 
    Name, 
    Date_of_Admission, 
    Discharge_Date
FROM [dbo].[healthcare_dataset]
WHERE DATEDIFF(DAY, Date_of_Admission, Discharge_Date) > 5;


-- 14. Show all medications used per admission (JOIN Patients)
SELECT 
    A.AdmissionID, 
    P.Name AS Patient_Name, 
   A.Medication
FROM Admissions A
JOIN Patients P 
    ON A.PatientID = P.PatientID;


-- 15. Count the number of patients per medical condition
SELECT 
    Medical_Condition, 
    COUNT(*) AS NumPatients
FROM [dbo].[healthcare_dataset]
GROUP BY Medical_Condition;


-- 16. Show each doctor and how many patients they treated
SELECT 
    Doctor, 
    COUNT(*) AS NumPatients
FROM [dbo].[healthcare_dataset]
GROUP BY Doctor;


-- 17. List each hospital and the number of doctors working there
SELECT 
    Hospital, 
    COUNT(DISTINCT Doctor) AS NumDoctors
FROM [dbo].[healthcare_dataset]
GROUP BY Hospital;


-- 18. Display patients discharged before '2024-01-01'
SELECT *
FROM [dbo].[healthcare_dataset]
WHERE Discharge_Date < '2024-01-01';


-- 19. Show patients with billing amounts above the average
SELECT 
    Name, 
    Billing_Amount
FROM [dbo].[healthcare_dataset]
WHERE Billing_Amount > (
    SELECT AVG(Billing_Amount)
    FROM [dbo].[healthcare_dataset]
);


-- 20. List patients who were given the medication 'Aspirin'
SELECT 
    Name, 
    Medication
FROM [dbo].[healthcare_dataset]
WHERE Medication = 'Aspirin';


-- 21. Show each patient's name, their doctor’s name, and hospital name (COALESCE for null diagnosis)
SELECT 
    P.Name AS Patient_Name,
    D.Name AS Doctor_Name,
    H.Name AS Hospital_Name,
    COALESCE(P.Medical_Condition, 'No Diagnosis') AS Diagnosis
FROM Admissions A
JOIN Patients P ON A.PatientID = P.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID
JOIN Hospitals H ON A.HospitalID = H.HospitalID;


-- 22. List patients admitted more than once
SELECT 
    Name, 
    COUNT(*) AS NumAdmissions
FROM [dbo].[healthcare_dataset]
GROUP BY Name
HAVING COUNT(*) > 1;


-- 23. Count patients per admission_type (only > 3 and not null)
SELECT 
    Admission_Type, 
    COUNT(*) AS NumPatients
FROM [dbo].[healthcare_dataset]
GROUP BY Admission_Type
HAVING COUNT(*) > 3 
   AND Admission_Type IS NOT NULL;


-- 24. List patients with more than one distinct medical condition
SELECT 
    P.Name, 
    COUNT(DISTINCT P.Medical_Condition) AS NumConditions
FROM Patients P
INNER JOIN Admissions A 
    ON P.PatientID = A.PatientID
WHERE P.Medical_Condition IS NOT NULL
GROUP BY P.Name
HAVING COUNT(DISTINCT P.Medical_Condition) > 1;


-- 25. Show hospitals where the total billing > 50000
SELECT 
    Hospital, 
    SUM(Billing_Amount) AS TotalBilling
FROM [dbo].[healthcare_dataset]
GROUP BY Hospital
HAVING SUM(Billing_Amount) > 50000;


-- 26. Using a CTE, show patients over age 40 admitted as 'Urgent'
WITH PatientCTE AS (
    SELECT 
        Name, 
        Hospital, 
        Doctor, 
        Age
    FROM [dbo].[healthcare_dataset]
    WHERE Age > 40 
      AND Admission_Type = 'Urgent'
)
SELECT * 
FROM PatientCTE;


-- 27. Use subquery to find all patients treated by the doctor who treated Ahmed
SELECT 
    Name, 
    Doctor
FROM [dbo].[healthcare_dataset]
WHERE Doctor = (
    SELECT Doctor
    FROM [dbo].[healthcare_dataset]
    WHERE Name = 'Ahmed'
);


-- 28. Show all admissions at 'Alex Medical Center' with details
SELECT 
    A.AdmissionID,
    A.PatientID,
    A.Date_of_Admission,
    A.Discharge_Date,
    A.Admission_Type,
    H.Name AS Hospital_Name
FROM dbo.Admissions A
INNER JOIN dbo.Hospitals H 
    ON A.HospitalID = H.HospitalID
WHERE H.Name = 'Alex Medical Center';


-- 29. List patients discharged 10 or more days after admission
SELECT 
    Name, 
    Date_of_Admission, 
    Discharge_Date,
    DATEDIFF(DAY, Date_of_Admission, Discharge_Date) AS DaysInHospital
FROM [dbo].[healthcare_dataset]
WHERE DATEDIFF(DAY, Date_of_Admission, Discharge_Date) >= 10;


-- 30. Patients in rooms 100–200 treated by Dr. Mona (via Doctors.Name)
-- Includes Hospital and an AgeCategory using CASE
SELECT
    P.Name  AS Patient_Name,
    P.Age,
    A.Room_Number,
    D.Name  AS Doctor_Name,
    H.Name  AS Hospital_Name,
    CASE
        WHEN P.Age > 50 THEN 'Senior'
        ELSE 'Adult'
    END     AS AgeCategory
FROM dbo.Admissions AS A
INNER JOIN dbo.Patients  AS P ON A.PatientID  = P.PatientID
INNER JOIN dbo.Doctors   AS D ON A.DoctorID  = D.DoctorID
INNER JOIN dbo.Hospitals AS H ON A.HospitalID = H.HospitalID
WHERE A.Room_Number BETWEEN 100 AND 200
  AND D.Name = 'Dr. Mona'
ORDER BY P.Age DESC;


-- 31. Show number of admissions per insurance provider
SELECT 
    Insurance_Provider, 
    COUNT(*) AS NumAdmissions
FROM [dbo].[healthcare_dataset]
GROUP BY Insurance_Provider;
