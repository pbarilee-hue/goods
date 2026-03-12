SELECT * FROM sql_barilee.customer_profile_dataset;
SELECT * FROM sql_barilee.purchase_history_dataset;
SELECT * FROM sql_barilee.products_dataset;

-- find the email & phone number of males that bought rice
select customer_profile_dataset.email, customer_profile_dataset.phone_number, customer_profile_dataset.gender, 
products_dataset.product_name
from customer_profile_dataset join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id where gender = "male" and product_name = "rice"
group by customer_profile_dataset.email, customer_profile_dataset.phone_number, customer_profile_dataset.gender, products_dataset.product_name;


-- which year has the highest purchase from Arizona
select cast(purchase_history_dataset.purchase_date as year) as year, round(sum(purchase_history_dataset.total_amount))
 as Highest_purchase, customer_profile_dataset.state
from purchase_history_dataset left join customer_profile_dataset on
purchase_history_dataset.customer_id = customer_profile_dataset.customer_id where state = 'AZ'
group by Year
order by Highest_purchase desc limit 1;

-- 1 we realised that all our meat was tinted
-- please provide the neccessary customer and order details so that we can retreive our product

select customer_profile_dataset.first_name, customer_profile_dataset.last_name,
customer_profile_dataset.phone_number, products_dataset.category from customer_profile_dataset
join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id
where category = 'meats' group by first_name, last_name, phone_number;


select customer_profile_dataset.email, customer_profile_dataset.phone_number, sum(purchase_history_dataset.quantity) as quantity, products_dataset.category
from customer_profile_dataset join purchase_history_dataset
on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id
where category = 'meats' group by customer_profile_dataset.email, customer_profile_dataset.phone_number;

-- what is the average price of items bought by males

select round(avg(products_dataset.price_per_unit)) as AvgPrice, customer_profile_dataset.gender, products_dataset.product_name 
from products_dataset join purchase_history_dataset on products_dataset.product_id = purchase_history_dataset.product_id
left join customer_profile_dataset on purchase_history_dataset.customer_id = customer_profile_dataset.customer_id
where gender = 'male' group by gender, product_name;

-- which brand is the most profitable by females
select customer_profile_dataset.gender, sum(purchase_history_dataset.total_amount) as most_profitable, 
products_dataset.brand from customer_profile_dataset
join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id
where gender = 'female' group by customer_profile_dataset.gender, products_dataset.brand order by most_profitable desc limit 1;

-- most profitable 5 states
select (customer_profile_dataset.state), sum(purchase_history_dataset.total_amount) as amount from purchase_history_dataset
join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id left join customer_profile_dataset 
on purchase_history_dataset.customer_id = customer_profile_dataset.customer_id group by state order by amount desc limit 5;


-- select email, phone number of male that bought rice
select customer_profile_dataset.email, customer_profile_dataset.phone_number, customer_profile_dataset.gender,
products_dataset.product_name from customer_profile_dataset join purchase_history_dataset on customer_profile_dataset.customer_id
= purchase_history_dataset.customer_id join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id
where gender = 'male' and product_name = 'rice' group by email, phone_number, gender, product_name;

-- city that bought more products
select customer_profile_dataset.city, sum(products_dataset.price_per_unit) as most_profitable from customer_profile_dataset join purchase_history_dataset
on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id left join products_dataset
on purchase_history_dataset.product_id = products_dataset.product_id group by city order by most_profitable desc;

-- Which gender Purchased meat the most
select customer_profile_dataset.gender, sum(purchase_history_dataset.quantity) quantity, products_dataset.category from customer_profile_dataset
join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id left join 
products_dataset on purchase_history_dataset.product_id = products_dataset.product_id where category = 'meats'
group by gender order by quantity desc limit 1;

-- How many fruits and milk were bought
select products_dataset.category, products_dataset.product_name, sum(purchase_history_dataset.quantity) as quantity from products_dataset
left join purchase_history_dataset on products_dataset.product_id = purchase_history_dataset.product_id 
where category = 'fruits' and product_name = 'milk' group by category, product_name;

-- LIST Phone number that bought over 3 items
select distinct(customer_profile_dataset.phone_number) as phone_number, purchase_history_dataset.quantity from customer_profile_dataset
left join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
where quantity >3 order by quantity desc;

-- what is the average price of items bought by males
select avg(products_dataset.price_per_unit) as avg_price, customer_profile_dataset.gender from customer_profile_dataset
join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id 
where gender = 'male' order by avg_price;

-- list the customer name,product name and quantity of all customers that bought grains
select customer_profile_dataset.first_name, customer_profile_dataset.last_name, products_dataset.product_name,
sum(purchase_history_dataset.quantity) as quantity, products_dataset.category from customer_profile_dataset 
join purchase_history_dataset on customer_profile_dataset.customer_id = purchase_history_dataset.customer_id 
left join products_dataset on purchase_history_dataset.product_id = products_dataset.product_id
where category = 'grains' group by first_name, last_name, product_name, category order by quantity desc;
