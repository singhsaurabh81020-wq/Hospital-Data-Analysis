---all records ---
select * from Hospital_Data;
---total records count---
select count(*) as total_records 
from Hospital_Data;
---top 10 records ---
select top 10* from Hospital_Data;
---department wise summary records----
select department, 
count(*) as total_patients,
sum(Bill_Amount) as Total_Billing,
avg (Bill_Amount) as Average_Bill
from Hospital_Data
group by  department
order by Total_Billing DESC;
---mising value---
select 
sum(case when patient_ID is null then 1 else 0 end) as Missing_patient_Id,
sum(case when Department is Null then 1 else 0 end) as Missing_Dpartment,
sum(case when Bill_Amount is Null then 1 else 0 end ) as Missing_Bill
from Hospital_Data;
---department wise  patient count---
select Department,
count(*) as Total_patients
from Hospital_Data
group by Department 
order by Total_Patients DESC;