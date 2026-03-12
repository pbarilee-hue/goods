SELECT * FROM sql_class.nysc_registration_data;

-- SECTION 1 — Basic SELECT & Filtering

 -- 1 Retrieve all columns from the table
 select id, Fullname, Age, Gmail, `Origin State`, `Preferred State`, Institution, `Institution State`,
 `Course Study`, Telephone, `Graduating Honors` from nysc_registration_data;
 
 -- 2  Show only the Fullname, Age, and Gmail of all registrants
 select fullname, age, gmail from nysc_registration_data;
 
 -- 3  List all registrants whose age is greater than 25
 select fullname, age from nysc_registration_data
 where age > 25;
 
 -- 4  Display all records where the origin state is 'Lagos'.
 select id, fullname, age, gmail, `origin state`, `preferred state`, institution, `institution state`,
 `course study`, telephone, `graduating honors` from nysc_registration_data
 where `Origin State` = 'lagos';
 
 -- 5  Find all registrants who graduated with 'First Class'
  select fullname, `graduating honors` from nysc_registration_data
 where `Graduating Honors` = 'first class';
 
 -- 6. Retrieve the names of registrants whose preferred state is 'Abuja' and origin state is kano
 select fullname, `origin state`, `preferred state` from nysc_registration_data
 where `Preferred State` = 'abuja' and `origin state` = 'kano';
 
 -- 7. Show all registrants whose email address ends with '@gmail.com'
  select fullname, gmail from nysc_registration_data
 where gmail like '%gmail.com';
 
 
 -- SECTION 2 — Sorting & Distinct
 
 -- 1. List all unique origin states in the dataset
 select distinct(`origin state`) as origin_state from nysc_registration_data;
 
 -- 2. Display all registrants ordered by Age in descending order
 select fullname, age from nysc_registration_data
 order by age desc;
 
 -- 3. Show the top 5 oldest registrants
 select fullname, age from nysc_registration_data
 order by age desc limit 5;
 
 -- 4. Find all unique institutions in the dataset
 select distinct(institution) from nysc_registration_data;
 
 
 -- SECTION 3 — Aggregation & Grouping
 
 -- 1. Count the total number of registrants
 select count(id) as total_no from nysc_registration_data;
 
 -- 2. Find the average age of all registrants
 select avg(age) as avg_age from nysc_registration_data;
 
 -- 3. Count how many registrants come from each origin state
 select `origin state`, count(Fullname) as no_registrants from nysc_registration_data
 group by `Origin State`;
 
 -- 4. Show the number of registrants from each preferred state, ordered from most to least preferred
 select `preferred state`, count(`preferred state`) as no_registrants from nysc_registration_data
 group by `Preferred State` order by no_registrants desc;
 
 -- 5  Display the number of graduates by each graduating honors category.
 select `graduating honors`, count(`graduating honors`) as No_of_honors 
 from nysc_registration_data
 group by `Graduating Honors` order by No_of_honors desc;
 
 -- 6 Find the average age of registrants for each institution
 select avg(age) as avg_age, institution from nysc_registration_data
 group by Institution;
 
 
 -- SECTION 4 — Conditional & Filtering Aggregates
 
 -- 1. Find all institutions that have more than 100 registrants
 select Institution, count(institution) as institutes from nysc_registration_data
  group by Institution having institutes > 100 order by institutes desc;
 
 -- 2. Count how many registrants from Rivers State prefer to serve in Lagos
 select `origin state`, count(`preferred state`) as lagos from nysc_registration_data
 where `Origin State` = 'rivers' and `Preferred State` = 'lagos';
 
 -- 3 Calculate the average age of registrants who graduated with Second Class Upper
 select avg(age) as avg_age, `graduating honors` from nysc_registration_data
 where `Graduating Honors` = 'second class upper';
 
 -- 4 List all courses that have more than 50 graduates.
 select `course study`, count(`course study`) as graduates from nysc_registration_data
 group by `Course Study` order by graduates desc;
 
 -- 5  Find the youngest and oldest registrant
 select fullname, age from nysc_registration_data
 order by age asc limit 1;
 
 select fullname, age from nysc_registration_data
 order by age desc limit 1;
 
 -- SECTION 5 — Subqueries & Analytical Thinking
 
 -- 1. Find registrants whose age is above the overall average age
 select avg(age) as avg_age from nysc_registration_data;
 
 select fullname, age from nysc_registration_data
 where age > (select avg(age) as avg_age from nysc_registration_data);
 
-- 2. List all registrants who attended an institution located in the same state as their origin state.
select fullname, `origin state`, `institution state` from nysc_registration_data
where `Origin State` = `Institution State`;

-- 3. Identify the most common course of study among registrants
select `course study`, count(`course study`) as total_registrant from nysc_registration_data
group by `Course Study` order by total_registrant desc limit 1;

-- 4.  Find the preferred state of the youngest registrant
select fullname, age, `preferred state` from nysc_registration_data
order by age asc limit 1;

-- 5.  Show the institution(s) that produced the highest number of First Class graduates.
select institution, count(`graduating honors`) as no_of_first_class from nysc_registration_data
where `Graduating Honors` = 'first class' group by Institution
order by no_of_first_class desc;

-- 6. List all origin states whose registrants prefer to serve outside their home state.
select fullname, `origin state`, `preferred state` from nysc_registration_data
where `Origin State` != `Preferred State`;

-- 7. Determine which institution state contributes the most registrants.
select `institution state`, count(fullname) as most_registrants from nysc_registration_data
group by `Institution State` order by most_registrants desc limit 1;

-- 8 . Find all registrants whose course study matches any course studied at University of Lagos (using a subquery)
select institution from nysc_registration_data
where Institution = 'university of lagos';

select fullname, `course study` from nysc_registration_data = (select institution from nysc_registration_data
where Institution = 'university of lagos');

-- BONUS CHALLENGES

-- . Find the top 3 most common institutions.
select Institution, count(Institution) as top_institution from nysc_registration_data
group by Institution order by top_institution desc limit 3;