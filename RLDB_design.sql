--Relational database Creation

create database digitalstoreDB;
use digitalstoreDB;

create table users
(
user_id int IDENTITY(1,1) primary key,
first_name varchar(50),
last_name varchar(50),
email varchar(100) unique,
country varchar(50)
);

create table sellers
(
seller_id int IDENTITY(1,1) primary key,
seller_name varchar(50),
contact_email varchar(100) unique,
country varchar(50)
);
CREATE TABLE Categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY ,
    category_name VARCHAR(100) NOT NULL
    );
    CREATE TABLE Products (
    product_id INT IDENTITY(1,2)PRIMARY KEY ,
    product_name VARCHAR(100),
    seller_id INT,
    category_id INT,
    price DECIMAL(10,2),
    stock_quantity INT,
    FOREIGN KEY (seller_id) REFERENCES Sellers(seller_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
    order_id INT identity(1,1)PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE OrderDetails (
    order_detail_id INT identity(1,1)PRIMARY KEY ,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Reviews (
    review_id INT identity(1,1)PRIMARY KEY,
    product_id INT,
    user_id INT,
    rating INT CHECK(rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
CREATE TABLE Payments (
    payment_id INT identity(1,1)PRIMARY KEY ,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


-- Inserting values into the Categories table
INSERT INTO Categories (category_name) VALUES
('Ebooks'),
('Software'),
('Online Courses'),
('Graphic Design Templates'),
('Music Tracks'),
('Photography'),
('Programming Tutorials'),
('Video Editing Tools'),
('Business Guides'),
('Language Learning'),
('Web Development'),
('Data Science'),
('Mobile Apps'),
('Game Assets'),
('Marketing Tools'),
('Finance & Investment'),
('Cooking Recipes'),
('Health & Fitness'),
('UI/UX Templates'),
('3D Models');


-- Inserting values into the Sellers table
INSERT INTO Sellers (seller_name, contact_email, country) VALUES
('TechSoft', 'support@techsoft.com', 'USA'),
('BookWorld', 'sales@bookworld.com', 'India'),
('SkillMasters', 'hello@skillmasters.com', 'UK'),
('CreativeBytes', 'contact@creativebytes.com', 'Canada'),
('CodeGenius', 'info@codegenius.com', 'Australia'),
('EbookHub', 'support@ebookhub.com', 'USA'),
('GlobalCourses', 'team@globalcourses.com', 'Germany'),
('PhotoPro', 'sales@photopro.com', 'France'),
('SoftSolutions', 'help@softsolutions.com', 'India'),
('MasteryTech', 'contact@masterytech.com', 'UK'),
('QuickLearn', 'info@quicklearn.com', 'New Zealand'),
('SkillNest', 'support@skillnest.com', 'USA'),
('ProEbooks', 'team@proebooks.com', 'Canada'),
('DataWiz', 'help@datawiz.com', 'Australia'),
('DigitalWorld', 'sales@digitalworld.com', 'USA'),
('BrightMind', 'contact@brightmind.com', 'Spain'),
('LearnPlus', 'info@learnplus.com', 'South Africa'),
('TechMinds', 'support@techminds.com', 'India'),
('StudySphere', 'hello@studysphere.com', 'Italy'),
('SoftEra', 'contact@softera.com', 'Mexico');


--Inserting values into the Users table
INSERT INTO Users (first_name, last_name, email, country) VALUES
('John', 'Doe', 'john@example.com', 'USA'),
('Alice', 'Smith', 'alice@example.com', 'UK'),
('Raj', 'Kumar', 'raj@example.com', 'India'),
('Maria', 'Gomez', 'maria@example.com', 'Spain'),
('David', 'Lee', 'david@example.com', 'Canada'),
('Emma', 'Brown', 'emma@example.com', 'Australia'),
('Michael', 'Johnson', 'michael@example.com', 'USA'),
('Sofia', 'Martinez', 'sofia@example.com', 'Mexico'),
('Liam', 'Wilson', 'liam@example.com', 'New Zealand'),
('Olivia', 'Taylor', 'olivia@example.com', 'UK'),
('Noah', 'Anderson', 'noah@example.com', 'USA'),
('Ava', 'Thomas', 'ava@example.com', 'Canada'),
('Ethan', 'White', 'ethan@example.com', 'Australia'),
('Isabella', 'Harris', 'isabella@example.com', 'USA'),
('James', 'Clark', 'james@example.com', 'South Africa'),
('Mia', 'Robinson', 'mia@example.com', 'India'),
('Alexander', 'Lewis', 'alexander@example.com', 'Germany'),
('Charlotte', 'Walker', 'charlotte@example.com', 'France'),
('Benjamin', 'Hall', 'benjamin@example.com', 'Italy'),
('Amelia', 'Allen', 'amelia@example.com', 'USA');


-- Inserting values into the Products table
INSERT INTO Products (product_name, seller_id, category_id, price, stock_quantity) VALUES
('Python Basics Ebook', 2, 1, 15.00, 100),
('Advanced SQL Guide', 2, 1, 20.00, 50),
('Photo Editing Software', 1, 2, 45.00, 200),
('Data Science Course', 3, 3, 100.00, 80),
('Java Programming Masterclass', 6, 8, 75.00, 60),
('Web Development Bootcamp', 6, 8, 60.00, 100),
('Guitar Lessons for Beginners', 8, 4, 40.00, 80),
('Digital Marketing Guide', 7, 6, 35.00, 120),
('Yoga for Beginners', 9, 3, 20.00, 200),
('Photography Masterclass', 8, 2, 50.00, 90),
('Business Strategy 101', 7, 5, 45.00, 110),
('Mobile App Development', 6, 8, 85.00, 70),
('Healthy Cooking Recipes', 9, 6, 25.00, 150),
('Piano Lessons Online', 8, 4, 30.00, 130),
('Stock Market Basics', 7, 5, 55.00, 90),
('Video Editing Software', 5, 2, 65.00, 60),
('3D Animation Course', 5, 4, 90.00, 50),
('Advanced Excel Skills', 7, 5, 40.00, 100),
('Keto Diet Plan', 9, 3, 15.00, 180),
('C++ Programming Guide', 6, 8, 50.00, 90),
('SEO Optimization Course', 7, 6, 45.00, 100),
('Music Production Basics', 8, 1, 70.00, 70),
('Artificial Intelligence Bootcamp', 6, 8, 120.00, 50),
('Creative Writing Workshop', 2, 1, 30.00, 150);


-- Inserting values into the Orders table
INSERT INTO Orders (user_id, order_date, total_amount) VALUES
(1, '2025-08-01', 35.00),
(2, '2025-08-02', 145.00),
(3, '2025-08-03', 100.00),
(4, '2025-08-04', 75.00),
(5, '2025-08-04', 40.00),
(6, '2025-08-05', 90.00),
(7, '2025-08-05', 45.00),
(8, '2025-08-06', 35.00),
(9, '2025-08-06', 65.00),
(10, '2025-08-07', 50.00),
(4, '2025-08-07', 85.00),
(5, '2025-08-08', 25.00),
(6, '2025-08-08', 30.00),
(7, '2025-08-09', 55.00),
(8, '2025-08-09', 90.00),
(9, '2025-08-10', 40.00),
(10, '2025-08-10', 15.00),
(4, '2025-08-11', 50.00),
(5, '2025-08-11', 45.00),
(6, '2025-08-12', 70.00),
(7, '2025-08-12', 100.00),
(8, '2025-08-13', 120.00),
(9, '2025-08-13', 30.00);

--Inserting values into the OrderDetails table
INSERT INTO OrderDetails (order_id, product_id, quantity, price) VALUES
(4, 7, 1, 45.00),
(4, 9, 1, 25.00),
(5, 15, 2, 15.00),
(6, 13, 1, 65.00),
(6, 17, 1, 25.00),
(7, 19, 1, 40.00),
(8, 23, 1, 85.00),
(9, 25, 1, 25.00),
(10, 11, 1, 55.00),
(11, 3, 1, 40.00),
(12, 13, 1, 90.00),
(13, 5, 1, 20.00),
(14, 15, 1, 15.00),
(15, 29, 1, 35.00),
(16, 17, 1, 45.00),
(17, 35, 1, 50.00),
(18, 19, 1, 120.00),
(19, 37, 2, 30.00),
(20, 1, 1, 75.00),
(20, 3, 1, 60.00);

-- Inserting values into the Reviews table
INSERT INTO Reviews (product_id, user_id, rating, review_text, review_date) VALUES
(1, 1, 5, 'Very helpful ebook for beginners.', '2025-08-05'),
(3, 2, 4, 'Great course, learned a lot.', '2025-08-06'),
(7, 4, 5, 'Very insightful.', '2025-08-04'),
(9, 5, 4, 'Great recipes.', '2025-08-04'),
(13, 6, 5, 'Best video editing tool.', '2025-08-05'),
(5, 6, 4, 'Good content.', '2025-08-05'),
(13, 7, 5, 'Helped a lot.', '2025-08-05'),
(7, 4, 5, 'Excellent course.', '2025-08-07'),
(17, 5, 4, 'Fun lessons.', '2025-08-08'),
(11, 6, 4, 'Clear explanations.', '2025-08-08'),
(3, 7, 5, 'Loved it!', '2025-08-09'),
(13, 8, 5, 'Amazing course.', '2025-08-09'),
(5, 9, 4, 'Good for beginners.', '2025-08-10'),
(15, 10, 4, 'Helped me lose weight.', '2025-08-10'),
(79, 4, 5, 'Very useful.', '2025-08-11'),
(17, 5, 4, 'Improved my SEO.', '2025-08-11'),
(19, 6, 5, 'Great guide.', '2025-08-12'),
(19, 7, 5, 'AI made simple.', '2025-08-12'),
(21, 8, 4, 'Fun workshop.', '2025-08-13'),
(1, 9, 5, 'Excellent ebook.', '2025-08-13'),
(25, 10, 5, 'Very detailed.', '2025-08-13'),
(23, 4, 4, 'Good basics.', '2025-08-13');

--Inserting values into the Payments table
INSERT INTO Payments (order_id, payment_date, payment_method, amount) VALUES
(1, '2025-08-01', 'Credit Card', 35.00),
(2, '2025-08-02', 'PayPal', 145.00),
(3, '2025-08-03', 'UPI', 100.00),
(4, '2025-08-04', 'Credit Card', 70.00),
(5, '2025-08-04', 'UPI', 30.00),
(6, '2025-08-05', 'PayPal', 90.00),
(7, '2025-08-05', 'Credit Card', 45.00),
(8, '2025-08-06', 'Debit Card', 35.00),
(9, '2025-08-06', 'UPI', 65.00),
(10, '2025-08-07', 'PayPal', 50.00),
(11, '2025-08-07', 'UPI', 85.00),
(12, '2025-08-08', 'Credit Card', 25.00),
(13, '2025-08-08', 'Debit Card', 30.00),
(14, '2025-08-09', 'PayPal', 55.00),
(15, '2025-08-09', 'Credit Card', 90.00),
(16, '2025-08-10', 'Debit Card', 40.00),
(17, '2025-08-10', 'Credit Card', 15.00),
(18, '2025-08-11', 'PayPal', 50.00),
(19, '2025-08-11', 'UPI', 45.00),
(20, '2025-08-12', 'Credit Card', 70.00);



select * from users;
select * from sellers;
select * from Products;
select * from orders;
select * from OrderDetails;
select * from Payments;
select *from Reviews;
select *from Categories;


------QUERRIES--------


-- Total revenue from all orders
SELECT SUM(total_amount) AS total_revenue
FROM Orders;

--  Average rating of all products
SELECT AVG(rating) AS average_rating
FROM Reviews;

--  Number of orders placed per user
SELECT u.user_id, u.first_name + ' ' + u.last_name AS customer_name, COUNT(o.order_id) AS order_count
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.first_name, u.last_name;


--Show all products with category and seller
select p.product_name,c.category_name,s.seller_name,p.price from products p
join categories c on p.product_id=c.category_id
join sellers s on p.product_id=s.seller_id;


---- List all orders with customer names and total amount
select o.order_id,u.first_name + ' ' + u.last_name as customer_name,o.total_amount
from Orders O
JOIN users u on o.user_id=u.user_id
order by o.total_amount desc ;

--Total quantity sold per product
select * from OrderDetails; 
select p.product_name,sum(od.quantity)as total_quantity,sum(od.price) as total_sales from OrderDetails od
join Products p on od.product_id=p.product_id
group by p.product_name
order by total_sales;

-- Top 5 most expensive products
select top 5 product_name,price 
from Products
order by price desc;

--. Orders placed in the last month
SELECT order_id, order_date, total_amount
FROM Orders
WHERE order_date >= DATEADD(MONTH, -1, GETDATE());

-- Show all reviews with product and user info
SELECT r.review_id, p.product_name, u.first_name + ' ' + u.last_name AS reviewer_name,
       r.rating, r.review_text, r.review_date
FROM Reviews r
JOIN Products p ON r.product_id = p.product_id
JOIN Users u ON r.user_id = u.user_id;

--Total revenue per seller
SELECT s.seller_name, SUM(od.price) AS seller_revenue
FROM Sellers s
JOIN Products p ON s.seller_id = p.seller_id
JOIN OrderDetails od ON p.product_id = od.product_id
GROUP BY s.seller_name
ORDER BY seller_revenue DESC;


--  Users who have never placed an order
SELECT u.user_id, u.first_name, u.last_name
FROM Users u
WHERE NOT EXISTS (
    SELECT 1 FROM Orders o WHERE o.user_id = u.user_id
);

--  Rank products by total sales
WITH ProductSales AS (
    SELECT p.product_id, p.product_name, SUM(od.price) AS total_sales
    FROM Products p
    JOIN OrderDetails od ON p.product_id = od.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT product_name, total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM ProductSales;
