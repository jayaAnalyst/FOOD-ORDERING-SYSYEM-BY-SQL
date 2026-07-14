<--INSERTS-->
INSERT INTO SFO.RESTURANTS (RESTURANT_NAME, LOCATION) VALUES
('Golden Dragon', 'Downtown'),
('Pizza Palace', 'Mission District'),
('Burger Joint', 'SOMA'),
('Taco Fiesta', 'Marina');
SELECT* FROM SFO.RESTURANTS;

INSERT INTO SFO.MENU (RESTURANT_ID, ITEM_NAME) VALUES
(1, 'Kung Pao Chicken'), (1, 'Spring Rolls'), (1, 'Fried Rice'),
(2, 'Pepperoni Pizza'), (2, 'Garlic Knots'), (2, 'Margherita Pizza'),
(3, 'Cheeseburger'), (3, 'French Fries'), (3, 'Vanilla Milkshake'),
(4, 'Chicken Taco'), (4, 'Burrito Bowl'), (4, 'Guacamole & Chips');
SELECT * FROM SFO.MENU;

INSERT INTO SFO.CUSTOMERS (CUSTOMER_NAME, PHONE_NUMBER, ADDRESS) VALUES
('JAYASREE DEY', '555-0101', '123 Market St'),
('BIDISHA BISWAS', '555-0102', '456 Valencia St'),
('AYAN BHATTACHARYA', '555-0103', '789 Folsom St'),
('RIYA AGARWAL', '555-0104', '101 Chestnut St');
SELECT * FROM SFO.CUSTOMERS;

INSERT INTO SFO.ORDERS (CUSTOMER_ID, STATUS) VALUES
(1, 'Delivered'),
(2, 'Delivered'),
(3, 'Preparing'),
(4, 'Cancelled'),
(1, 'Delivered');
SELECT * FROM SFO.ORDERS;

ALTER TABLE SFO.ORDER_ITEMS ADD COLUMN ORDER_ID INT REFERENCES SFO.ORDERS(ORDER_ID);
INSERT INTO SFO.ORDER_ITEMS (ORDER_ID, MENU_ID, QUANTITY) VALUES
(1, 1, 2), (1, 2, 1), -- JAYASREE ordered Kung Pao Chicken and Spring Rolls
(2, 4, 1), (2, 5, 2), -- BIDISHA ordered Pepperoni Pizza and Garlic Knots
(3, 7, 1), (3, 8, 1), -- AYAN ordered Cheeseburger and Fries
(4, 10, 3),           -- RIYA ordered 3 Chicken Tacos (Cancelled)
(5, 3, 2);            -- JAYASREE ordered Fried Rice
SELECT * FROM SFO.ORDER_ITEMS;

INSERT INTO SFO.PEYMENTS (ORDER_ID, AMOUNT, PAYMENT_METHOD) VALUES
(1, 35.50, 'Credit Card'),
(2, 22.00, 'Cash'),
(3, 15.75, 'PAYPAL'),
(5, 18.00, 'Credit Card');
SELECT * FROM SFO.PEYMENTS;

INSERT INTO SFO.DELIVERY (ORDER_ID, DELIVERY_TIME) VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '30 minutes'),
(2, CURRENT_TIMESTAMP - INTERVAL '15 minutes'),
(5, CURRENT_TIMESTAMP);
SELECT * FROM SFO.DELIVERY;