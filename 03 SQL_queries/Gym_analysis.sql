
select * from members

-- How many total members are there??
select count(*)
from members

--How many distinct cities we operate in??
select distinct city
from members

--Which city has the most members??
select city, count(member_id) as [No._of_Members]
from members
group by city
order by count(member_id) desc

--How many members are above 30??
select count(age) [above 30 members]
from members
where age > 30 

-----------------------------------------------------------------------------------------------------------------------

select * from members
select * from membership_plans
select * from subscriptions

------Revenue Per Plan-----------
select mp.plan_name,
	sum(p.amount) as Total_revenue
from payments p
inner join 
subscriptions s
	on p.subscription_id=s.subscription_id
inner join 
membership_plans mp
	on s.plan_id=mp.plan_id
group by mp.plan_name

-----Number of members per plan---------

select mp.plan_name,
	count (distinct s.member_id) as Total_members
from subscriptions s 
inner join 
membership_plans mp
	on s.plan_id=mp.plan_id
group by mp.plan_name

-----------Average revenue per subscription----------

select mp.plan_name,
	avg(s.final_price) as Avg_subs_price
from subscriptions s
inner join
membership_plans mp
	on s.plan_id=mp.plan_id
group by mp.plan_name

-------Total cancelled subscriptions-----------------

select 
	count(*) [Total_cancellations]
from cancellations c
inner join 
subscriptions s
	on c.subscription_id=s.subscription_id

---------Which plan has highest cancellations---------

select mp.plan_name,
	count(*) [Total_cancellations]
from cancellations c 
inner join 
subscriptions s
	on c.subscription_id=s.subscription_id
inner join
membership_plans mp
	on s.plan_id=mp.plan_id
group by mp.plan_name
order by Total_cancellations desc





select mp.plan_name,
	count(s.subscription_id) [Total_subscriptions],
	count(c.cancellation_id) [Total_cancellations],
	round(
		(count(c.cancellation_id) *100 / nullif(count(s.subscription_id),0)),2
		) [Cancellation_percent]
from membership_plans mp
left join
subscriptions s
	on mp.plan_id=s.plan_id
left join
cancellations c
	on s.subscription_id=c.subscription_id
group by mp.plan_name
order by Cancellation_percent desc
