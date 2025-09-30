select * from bank_analytics

1. Find the Total customers count

select count(*) as Totalcustomers from bank_analytics

2. How many customers left the bank(Churn Rate)

select sum(Exited) as churnedcustomers,
	count(*) as totalcustomers,
	(sum(Exited) * 100.0 / count(*)) as churnRatePercent from bank_analytics

3. Find the Churn Rate by County

select Geography,
		count(*) as TotalCustomers,
		sum(Exited) as ChurnedCustomers,
		Round(sum(Exited) * 100.0/count(*),2) as ChurnRatePercent from bank_analytics 
		group by Geography;

4. Identify the Average Balance of Churned vs Non-Churned

select Exited,
	round(Avg(Balance)::numeric,2) as AvgBalance
	from bank_analytics group by Exited;

5. How do you Active Vs Inactive Member in Churn

select IsActiveMember,
	count(*) as Total,
	sum(Exited) as Churned
from bank_analytics group by IsActiveMember;

6.Find the Average Balance and Salary of Active;

select 
	Round(avg(balance):: numeric,2) as AvgBalance,
	Round(avg(EstimatedSalary):: numeric,2) as avgsalary
from bank_analytics
where IsActiveMember = 1;

7. create the function that GetActiveMember from Bank_Analytics

create or Replace Function GetActiveMembers()
returns table (customerId int, surname varchar, Age int, Geography varchar, Balance float)
Language plpgsql as $$
Begin
	return query
	select b.customerId, b.surname, b.Age, b.Geography, b.Balance
	from bank_analytics b
	where b.IsActiveMember = 1;
END;
$$;

select * from GetActiveMembers();

8. Find the count creaditscore with group by Tenure.

select count('Creaditscore') from bank_analytics group by Tenure

9. Find the min, max and avg in creditscore with bank_analytic

select min(CreditScore) from bank_analytics
select max(CreditScore) from bank_analytics
select avg(CreditScore) from bank_analytics












