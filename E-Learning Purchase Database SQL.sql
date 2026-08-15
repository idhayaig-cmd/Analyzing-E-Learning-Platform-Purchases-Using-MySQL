																	#============================================================
																				# Database Setup & Data Entry
																	#============================================================
#========================= # Step 1: Create Database #=================

create database if not	exists elearning_purchases_db;

# ========================= # Step 2: use Database # ===================

use elearning_purchases_db;

#============================ # step 3: careate three tables #=====================
create table if not exists learners(
learner_id int primary key,
full_name varchar(100) not null,
country_name varchar(100) not null
);

desc learners;

create table if not exists courses(
course_id int auto_increment primary key unique,
course_name varchar(100) not null,
category varchar(100) not null,
unit_price decimal(10,2) not null
);

desc courses;

create table if not exists purchases(
purchase_id int auto_increment primary key,
learner_id int,
course_id int,
quantity int not null,
purchase_date datetime default current_timestamp,
foreign key (learner_id) references learners (learner_id),
foreign key (course_id) references courses (course_id)
);

desc purchases;

#======================================= # Insert sample data #=======================================
insert into learners (learner_id, full_name, country_name) values
(1, 'Jeni', 'India'),
(2, 'Sharon', 'London'),
(3, 'Stooty', 'USA'),
(4, 'Wilson', 'UK'),
(5, 'kevin', 'India');

select * from learners;

insert into courses (course_name, category, unit_price) values
('Excel', 'Data Analytics', 699.00),
('Power BI', 'Data Analytics', 899.00),
('MySQL', 'Database', 499.00),
('Python', 'Programming', 999.00),
('Advanced SQL', 'Database', 799.00),
('Artificial Intelligence', 'Artificial Intelligence', 1399.00);

select * from courses;

insert into purchases (learner_id, course_id, quantity) values
(1, 2, 3),
(2, 2, 1),
(3, 3, 2),
(1, 4, 1),
(5, 5, 2),
(4, 3, 4),
(2, 1, 2),
(1, 4, 5);

select * from purchases;

													#================================================================
																		# 2.Data Exploration Using Joins
													#=================================================================

#===================== # Combine learner, course, and purchase data # ====================

select l.learner_id, l.full_name, l.country_name, c.course_id, c.course_name, c.category, c.unit_price, p.purchase_id, p.quantity, p.purchase_date
from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id;

#=================== # Display: Learner name, Course name, Category, Quantity, Total amount, Purchase date # ===================

select
    l.full_name as learner_name,
    c.course_name,
    c.category,
    p.quantity,
    (c.unit_price * p.quantity) as Total_amount,
    p.purchase_date
from learners l
inner join purchases p on l.learner_id = p.learner_id
inner join courses c on p.course_id = c.course_id;

#=========== # Presentation Requirements:■ Format currency to 2 decimal places ■ Use column aliases ■ Sort by the highest total amount # =============

select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as category,
    p.quantity as quantity,
format (c.unit_price * p.quantity, 2) as Total_amount,
    p.purchase_date as purchase_date
from learners l
inner join purchases p on l.learner_id = p.learner_id
inner join courses c on p.course_id = c.course_id
order by (c.unit_price * p.quantity) DESC;

										#=================================================================================
															# 3. Core Analytical Queries (Q1–Q5) 
										#=================================================================================

#=========== # Q1. Display each learner’s total spending with their country.# =============

select l.full_name as learner_name,
l.country_name, coalesce(sum(c.unit_price * p.quantity),0) as total_spending
from learners l
left join purchases p on l.learner_id = p.learner_id
left join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country_name;

#=========== # Q2. Find the top 3 most purchased courses by quantity.# =============

select c.course_name, SUM(p.quantity) as total_quantity
from courses c
join purchases p on c.course_id = p.course_id
group by c.course_id, c.course_name
order by total_quantity desc
limit 3;

#=========== # Q3. Show each category: ● Total revenue ● Number of unique learners # =============

select c.category,
 sum(c.unit_price * p.quantity) as Total_revenue,
 count(distinct p.learner_id) as unique_learners
from courses c
join purchases p on c.course_id = p.course_id
group by c.category;

#=========== # Q4. List learners who purchased from more than one category.# =============

select l.learner_id, l.full_name as learner_name,
    count(distinct c.category) as category_count
from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name
having count(distinct c.category) > 1;

#=========== # Q5. Identify courses never purchased.# =============

select c.course_id, c.course_name
from courses c
left join purchases p on c.course_id = p.course_id
where p.course_id is null;

										#===================================================================================
															# 4. Subqueries & Correlated Subqueries
										#===================================================================================

#=========== # Q6. Find learners whose total spending is above the average learner spending.# =============

select l.full_name as learner_name,
    SUM(c.unit_price * p.quantity) as total_spending
from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name
having total_spending > (
    select avg(total_spending)
    from (select p.learner_id,SUM(c.unit_price * p.quantity) as total_spending
        from purchases p
        join courses c on p.course_id = c.course_id
        group by p.learner_id) as x
);
#=========== # Q7. Display courses whose price is higher than any course in the ‘Beginner’ category.# =============

select course_name, category, unit_price
from courses
where unit_price > all (
    select unit_price
    from courses
    where category = 'Beginner'
);

#=========== # Q8 . Find learners who spent more than the average spending in their country.# =============

with learner_spending as (
    select l.learner_id, l.full_name as learner_name, l.country_name,
        sum(c.unit_price * p.quantity) as total_spending
    from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name, l.country_name
)
select learner_name, country_name, total_spending
from learner_spending s
where total_spending > (
    select avg(s2.total_spending)
    from learner_spending s2
    where s2.country_name = s.country_name
);

													#================================================================
																# 5. CTE, CASE, View, and NULL Handling
													#================================================================

#=========== # Q9. Use a CTE to calculate total spending per learner, then: #Display learners with spending above 10,000.# =============
with learner_spending as (
    select l.learner_id, l.full_name as learner_name,
        sum(c.unit_price * p.quantity) as total_spending
    from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name
)
select learner_id, learner_name, total_spending
from learner_spending
where total_spending > 10000;

#=========== # Q10. CASE Expression classify learners based on spending:● Above 15,000 → “High Value”,● 8,000–15,000 → “Medium Value”,● Below 8,000 → “Low Value”.# =============

with learner_spending as (
    select l.learner_id, l.full_name as learner_name,
        sum(c.unit_price * p.quantity) as total_spending
    from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name
)
select learner_id, learner_name, total_spending
total_spending,
    case
        when total_spending > 15000 then 'High Value'
        when total_spending >= 8000 then 'Medium Value'
        else 'Low Value'
    end as spending_category
from learner_spending;

#=========== #Q11. NULL Handling ● Display all courses and replace NULL purchase counts with 0 using: IFNULL() or COALESCE()# =============

#====== COALESCE #======

select c.course_name,
coalesce(sum(p.quantity), 0) as purchase_count
from courses c
left join purchases p on c.course_id = p.course_id
group by c.course_id, c.course_name;

#===== IF Null #===

select c.course_name,
nullif(sum(p.quantity), 0) as purchase_count
from courses c
left join purchases p on c.course_id = p.course_id
group by c.course_id, c.course_name;

#=========== # Q12. View ● Create a view: category_performance_view ● Showing:● Category● Total revenue● Number of purchases● Average revenue per purchase# =============

create view category_performance_view as
select c.category,
    sum(unit_price * p.quantity) as total_revenue,
    count(p.purchase_id) as number_of_purchases,
    avg(c.unit_price * p.quantity) as average_revenue_per_purchase
from courses c
join purchases p on c.course_id = p.course_id
group by c.category;

select * from category_performance_view;