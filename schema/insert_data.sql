-- Sample Data for Swiggy Case Study
-- Dialect: PostgreSQL

-- 1. Insert Customers
INSERT INTO customers (customer_id, customer_name, reg_date) VALUES
(1, 'Anurag Sharma', '2023-01-15'),
(2, 'Priya Singh', '2023-02-10'),
(3, 'Rahul Verma', '2023-03-05'),
(4, 'Sneha Reddy', '2023-04-20'),
(5, 'Vikram Malhotra', '2023-05-12'),
(6, 'Megha Gupta', '2023-01-25'),
(7, 'Rohan Das', '2023-02-15'),
(8, 'Ishita Rao', '2023-03-20'),
(9, 'Karan Johar', '2023-04-10'),
(10, 'Sanya Malhotra', '2023-05-05');

-- 2. Insert Restaurants
INSERT INTO restaurants (restaurant_id, restaurant_name, city, opening_hours) VALUES
(101, 'Biryani Zone', 'Bangalore', '11:00-23:00'),
(102, 'Pizza Hut', 'Mumbai', '10:00-22:00'),
(103, 'Sagar Ratna', 'Delhi', '08:00-21:00'),
(104, 'Paradise Biryani', 'Hyderabad', '11:00-00:00'),
(105, 'Corner House', 'Bangalore', '12:00-22:30'),
(106, 'Wow! Momo', 'Kolkata', '10:00-22:00'),
(107, 'KFC', 'Pune', '11:00-23:00'),
(108, 'Burger King', 'Chennai', '09:00-23:00');

-- 3. Insert Riders
INSERT INTO riders (rider_id, rider_name, sign_up) VALUES
(501, 'Rajesh Kumar', '2022-12-01'),
(502, 'Amit Patel', '2023-01-15'),
(503, 'Suresh Mani', '2023-02-20'),
(504, 'Deepak Singh', '2023-03-10'),
(505, 'Arun Das', '2023-04-05'),
(506, 'Vikash Jha', '2023-05-15'),
(507, 'Sonia Gandhi', '2023-06-20'),
(508, 'Rahul Gandhi', '2023-07-10');

-- 4. Insert Orders
INSERT INTO orders (order_id, customer_id, restaurant_id, order_item, order_date, order_time, order_status, total_amount) VALUES
(1001, 1, 101, 'Chicken Biryani', '2023-06-01', '13:00:00', 'Delivered', 350.00),
(1002, 2, 102, 'Veggie Supreme', '2023-06-01', '20:30:00', 'Delivered', 450.00),
(1003, 3, 103, 'Masala Dosa', '2023-06-02', '09:00:00', 'Delivered', 120.00),
(1004, 4, 104, 'Mutton Biryani', '2023-06-02', '19:45:00', 'Delivered', 550.00),
(1005, 5, 105, 'Death by Chocolate', '2023-06-03', '21:15:00', 'Delivered', 280.00),
(1006, 1, 101, 'Paneer Tikka', '2023-06-04', '14:30:00', 'Cancelled', 180.00),
(1007, 2, 105, 'Hot Fudge', '2023-06-05', '19:00:00', 'Delivered', 150.00),
(1008, 4, 104, 'Double Masala Biryani', '2023-06-06', '21:00:00', 'Delivered', 400.00),
(1009, 6, 106, 'Chicken Steamed Momo', '2023-06-07', '18:30:00', 'Delivered', 220.00),
(1010, 7, 107, '8 pc Hot & Crispy', '2023-06-08', '20:00:00', 'Delivered', 650.00),
(1011, 8, 108, 'Whopper Meal', '2023-06-09', '12:45:00', 'Delivered', 320.00),
(1012, 9, 101, 'Paneer Biryani', '2023-06-10', '13:15:00', 'Cancelled', 250.00),
(1013, 10, 102, 'Farmhouse Pizza', '2023-06-11', '19:30:00', 'Delivered', 480.00),
(1014, 1, 103, 'Rava Idli', '2023-06-12', '08:30:00', 'Delivered', 90.00),
(1015, 2, 104, 'Hyd Dum Biryani', '2023-06-13', '21:00:00', 'Delivered', 420.00),
(1016, 3, 105, 'Mississippi Mud', '2023-06-14', '22:00:00', 'Delivered', 260.00),
(1017, 6, 101, 'Chicken Kabab', '2023-06-15', '14:00:00', 'Delivered', 150.00),
(1018, 7, 102, 'Peppy Paneer', '2023-06-16', '20:15:00', 'Delivered', 350.00),
(1019, 8, 103, 'Vada Sambar', '2023-06-17', '09:45:00', 'Delivered', 80.00),
(1020, 9, 104, 'Chicken 65', '2023-06-18', '21:30:00', 'Cancelled', 300.00),
(1021, 10, 105, 'Belgian Waffle', '2023-06-19', '21:45:00', 'Delivered', 180.00),
(1022, 1, 106, 'Veg Pan Fried Momo', '2023-06-20', '19:00:00', 'Delivered', 160.00),
(1023, 2, 107, 'Zinger Burger', '2023-06-21', '13:00:00', 'Delivered', 250.00),
(1024, 3, 108, 'Crispy Veg', '2023-06-22', '14:15:00', 'Delivered', 120.00),
(1025, 4, 101, 'Lollipop', '2023-06-23', '20:45:00', 'Delivered', 280.00);

-- 5. Insert Deliveries
INSERT INTO deliveries (delivery_id, order_id, delivery_status, delivery_time, rider_id) VALUES
(2001, 1001, 'Success', '13:45:00', 501),
(2002, 1002, 'Success', '21:10:00', 502),
(2003, 1003, 'Success', '09:30:00', 503),
(2004, 1004, 'Success', '20:30:00', 504),
(2005, 1005, 'Success', '21:50:00', 505),
(2007, 1007, 'Success', '19:20:00', 501),
(2008, 1008, 'Success', '21:35:00', 502),
(2009, 1009, 'Success', '19:10:00', 506),
(2010, 1010, 'Success', '20:45:00', 507),
(2011, 1011, 'Success', '13:20:00', 508),
(2013, 1013, 'Success', '20:10:00', 501),
(2014, 1014, 'Success', '09:05:00', 502),
(2015, 1015, 'Success', '21:35:00', 503),
(2016, 1016, 'Success', '22:30:00', 504),
(2017, 1017, 'Success', '14:35:00', 505),
(2018, 1018, 'Success', '21:00:00', 505),
(2019, 1019, 'Success', '10:20:00', 506),
(2021, 1021, 'Success', '22:20:00', 507),
(2022, 1022, 'Success', '19:40:00', 508),
(2023, 1023, 'Success', '13:40:00', 501),
(2024, 1024, 'Success', '14:55:00', 502),
(2025, 1025, 'Success', '21:20:00', 503);
