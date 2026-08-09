

-- Додаємо десять ресторанів мережі.
INSERT INTO restaurant.restaurants (
  name,
  location,
  phone_number,
  timezone,
  is_active
)
VALUES
  ('Urban Fork', '12 Khreshchatyk Street, Kyiv', '+380441001001', 'Europe/Kyiv', TRUE),
  ('Oak and Ember', '48 Velyka Vasylkivska Street, Kyiv', '+380441001002', 'Europe/Kyiv', TRUE),
  ('Market Table', '7 Rynok Square, Lviv', '+380321001003', 'Europe/Kyiv', TRUE),
  ('Sea Salt Kitchen', '21 Derybasivska Street, Odesa', '+380481001004', 'Europe/Kyiv', TRUE),
  ('North Garden', '15 Sumska Street, Kharkiv', '+380571001005', 'Europe/Kyiv', TRUE),
  ('Riverstone Grill', '9 Dmytro Yavornytskyi Avenue, Dnipro', '+380561001006', 'Europe/Kyiv', TRUE),
  ('Copper Spoon', '33 Soborna Street, Vinnytsia', '+380432001007', 'Europe/Kyiv', TRUE),
  ('Carpathian Plate', '18 Nezalezhnosti Street, Ivano-Frankivsk', '+380342001008', 'Europe/Kyiv', TRUE),
  ('Green Terrace', '26 Shevchenka Boulevard, Cherkasy', '+380472001009', 'Europe/Kyiv', TRUE),
  ('Old Town Bistro', '11 Teatralna Square, Chernivtsi', '+380372001010', 'Europe/Kyiv', TRUE);

-- Додаємо десять клієнтів із контактними даними.
INSERT INTO restaurant.customers (
  first_name,
  last_name,
  phone_number,
  address
)
VALUES
  ('Ivan', 'Shevchenko', '+380671110001', '10 Khreshchatyk Street, Kyiv'),
  ('Olena', 'Koval', '+380671110002', '21 Lesi Ukrainky Boulevard, Kyiv'),
  ('Maksym', 'Bondar', '+380671110003', '5 Rynok Square, Lviv'),
  ('Sofia', 'Melnyk', '+380671110004', '14 Derybasivska Street, Odesa'),
  ('Andrii', 'Tkachenko', '+380671110005', '55 Sumska Street, Kharkiv'),
  ('Mariia', 'Lysenko', '+380671110006', '17 Dmytro Yavornytskyi Avenue, Dnipro'),
  ('Dmytro', 'Hnatiuk', '+380671110007', '9 Soborna Street, Vinnytsia'),
  ('Kateryna', 'Polishchuk', '+380671110008', '32 Nezalezhnosti Street, Ivano-Frankivsk'),
  ('Viktor', 'Romaniuk', '+380671110009', '104 Shevchenka Boulevard, Cherkasy'),
  ('Nataliia', 'Savchenko', '+380671110010', '18 Holovna Street, Chernivtsi');

-- Додаємо основні посади працівників.
INSERT INTO restaurant.roles (name)
VALUES
  ('Manager'),
  ('Assistant Manager'),
  ('Chef'),
  ('Sous Chef'),
  ('Server'),
  ('Bartender'),
  ('Cashier'),
  ('Host'),
  ('Dishwasher'),
  ('Courier');

-- Додаємо категорії ресторанного меню.
INSERT INTO restaurant.categories (name)
VALUES
  ('Appetizers'),
  ('Soups'),
  ('Salads'),
  ('Main Courses'),
  ('Pasta'),
  ('Pizza'),
  ('Burgers'),
  ('Desserts'),
  ('Beverages'),
  ('Breakfast');

-- Додаємо основні інгредієнти та їх базові одиниці.
INSERT INTO restaurant.ingredients (
  name,
  base_unit
)
VALUES
  ('Wheat Flour', 'kg'),
  ('Tomatoes', 'kg'),
  ('Mozzarella Cheese', 'kg'),
  ('Chicken Breast', 'kg'),
  ('Ground Beef', 'kg'),
  ('Romaine Lettuce', 'kg'),
  ('Potatoes', 'kg'),
  ('Olive Oil', 'l'),
  ('Coffee Beans', 'kg'),
  ('Whole Milk', 'l');

-- Додаємо постачальників продуктів.
INSERT INTO restaurant.suppliers (
  name,
  phone_number
)
VALUES
  ('Golden Grain Supply', '+380501220001'),
  ('FreshFields Produce', '+380501220002'),
  ('Dairy House Distribution', '+380501220003'),
  ('Poultry Select', '+380501220004'),
  ('Prime Meats Company', '+380501220005'),
  ('Green Leaf Farms', '+380501220006'),
  ('Harvest Root Wholesale', '+380501220007'),
  ('Mediterranean Oils', '+380501220008'),
  ('Roastery Direct', '+380501220009'),
  ('Morning Dairy Logistics', '+380501220010');

-- Додаємо доступні типи замовлень.
INSERT INTO restaurant.order_types (
  code,
  name
)
VALUES
  ('dine_in', 'Dine-in'),
  ('takeaway', 'Takeaway'),
  ('delivery', 'Delivery');

-- Додаємо повний тижневий графік для всіх ресторанів.
INSERT INTO restaurant.restaurant_working_hours (
  restaurant_id,
  day_of_week,
  opening_time,
  closing_time,
  is_closed
)
SELECT
  r.id,
  v.day_of_week,
  v.opening_time::TIME,
  v.closing_time::TIME,
  v.is_closed
FROM (
  VALUES
    ('Urban Fork', 1, '09:00', '22:00', FALSE),
    ('Urban Fork', 2, '09:00', '22:00', FALSE),
    ('Urban Fork', 3, '09:00', '22:00', FALSE),
    ('Urban Fork', 4, '09:00', '22:00', FALSE),
    ('Urban Fork', 5, '09:00', '23:00', FALSE),
    ('Urban Fork', 6, '10:00', '23:00', FALSE),
    ('Urban Fork', 7, '10:00', '21:00', FALSE),
    ('Oak and Ember', 1, NULL, NULL, TRUE),
    ('Oak and Ember', 2, '10:00', '22:00', FALSE),
    ('Oak and Ember', 3, '10:00', '22:00', FALSE),
    ('Oak and Ember', 4, '10:00', '22:00', FALSE),
    ('Oak and Ember', 5, '10:00', '23:00', FALSE),
    ('Oak and Ember', 6, '10:00', '23:00', FALSE),
    ('Oak and Ember', 7, '11:00', '21:00', FALSE),
    ('Market Table', 1, '08:00', '21:00', FALSE),
    ('Market Table', 2, '08:00', '21:00', FALSE),
    ('Market Table', 3, '08:00', '21:00', FALSE),
    ('Market Table', 4, '08:00', '21:00', FALSE),
    ('Market Table', 5, '08:00', '22:00', FALSE),
    ('Market Table', 6, '09:00', '22:00', FALSE),
    ('Market Table', 7, '09:00', '20:00', FALSE),
    ('Sea Salt Kitchen', 1, '10:00', '22:00', FALSE),
    ('Sea Salt Kitchen', 2, '10:00', '22:00', FALSE),
    ('Sea Salt Kitchen', 3, '10:00', '22:00', FALSE),
    ('Sea Salt Kitchen', 4, '10:00', '22:00', FALSE),
    ('Sea Salt Kitchen', 5, '10:00', '23:30', FALSE),
    ('Sea Salt Kitchen', 6, '10:00', '23:30', FALSE),
    ('Sea Salt Kitchen', 7, '10:00', '22:00', FALSE),
    ('North Garden', 1, '09:30', '21:30', FALSE),
    ('North Garden', 2, '09:30', '21:30', FALSE),
    ('North Garden', 3, '09:30', '21:30', FALSE),
    ('North Garden', 4, '09:30', '21:30', FALSE),
    ('North Garden', 5, '09:30', '22:30', FALSE),
    ('North Garden', 6, '10:00', '22:30', FALSE),
    ('North Garden', 7, NULL, NULL, TRUE),
    ('Riverstone Grill', 1, '07:30', '20:00', FALSE),
    ('Riverstone Grill', 2, '07:30', '20:00', FALSE),
    ('Riverstone Grill', 3, '07:30', '20:00', FALSE),
    ('Riverstone Grill', 4, '07:30', '20:00', FALSE),
    ('Riverstone Grill', 5, '07:30', '21:00', FALSE),
    ('Riverstone Grill', 6, '08:00', '21:00', FALSE),
    ('Riverstone Grill', 7, '08:00', '19:00', FALSE),
    ('Copper Spoon', 1, '11:00', '22:00', FALSE),
    ('Copper Spoon', 2, '11:00', '22:00', FALSE),
    ('Copper Spoon', 3, '11:00', '22:00', FALSE),
    ('Copper Spoon', 4, '11:00', '22:00', FALSE),
    ('Copper Spoon', 5, '11:00', '23:00', FALSE),
    ('Copper Spoon', 6, '11:00', '23:00', FALSE),
    ('Copper Spoon', 7, '11:00', '22:00', FALSE),
    ('Carpathian Plate', 1, '10:00', '21:00', FALSE),
    ('Carpathian Plate', 2, NULL, NULL, TRUE),
    ('Carpathian Plate', 3, '10:00', '21:00', FALSE),
    ('Carpathian Plate', 4, '10:00', '21:00', FALSE),
    ('Carpathian Plate', 5, '10:00', '22:00', FALSE),
    ('Carpathian Plate', 6, '10:00', '22:00', FALSE),
    ('Carpathian Plate', 7, '10:00', '20:00', FALSE),
    ('Green Terrace', 1, NULL, NULL, TRUE),
    ('Green Terrace', 2, '08:30', '22:00', FALSE),
    ('Green Terrace', 3, '08:30', '22:00', FALSE),
    ('Green Terrace', 4, '08:30', '22:00', FALSE),
    ('Green Terrace', 5, '08:30', '23:00', FALSE),
    ('Green Terrace', 6, '09:00', '23:00', FALSE),
    ('Green Terrace', 7, '09:00', '21:00', FALSE),
    ('Old Town Bistro', 1, '09:00', '21:00', FALSE),
    ('Old Town Bistro', 2, '09:00', '21:00', FALSE),
    ('Old Town Bistro', 3, '09:00', '21:00', FALSE),
    ('Old Town Bistro', 4, '09:00', '21:00', FALSE),
    ('Old Town Bistro', 5, '09:00', '22:00', FALSE),
    ('Old Town Bistro', 6, '10:00', '23:00', FALSE),
    ('Old Town Bistro', 7, '10:00', '20:00', FALSE)
) AS v (
  restaurant_name,
  day_of_week,
  opening_time,
  closing_time,
  is_closed
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name;

-- Додаємо по одному столу для кожного ресторану.
INSERT INTO restaurant.restaurant_tables (
  restaurant_id,
  table_number,
  capacity,
  seating_area,
  is_active
)
SELECT
  r.id,
  v.table_number,
  v.capacity,
  v.seating_area,
  v.is_active
FROM (
  VALUES
    ('Urban Fork', 1, 2, 'Window Area', TRUE),
    ('Oak and Ember', 1, 4, 'Main Hall', TRUE),
    ('Market Table', 1, 6, 'Main Hall', TRUE),
    ('Sea Salt Kitchen', 1, 4, 'Terrace', TRUE),
    ('North Garden', 1, 8, 'Private Room', TRUE),
    ('Riverstone Grill', 1, 6, 'River View', TRUE),
    ('Copper Spoon', 1, 4, 'Main Hall', TRUE),
    ('Carpathian Plate', 1, 6, 'Garden Area', TRUE),
    ('Green Terrace', 1, 4, 'Terrace', TRUE),
    ('Old Town Bistro', 1, 10, 'Private Room', TRUE)
) AS v (
  restaurant_name,
  table_number,
  capacity,
  seating_area,
  is_active
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name;

-- Додаємо працівників до відповідних ресторанів.
INSERT INTO restaurant.employees (
  restaurant_id,
  role_id,
  first_name,
  last_name,
  hire_date
)
SELECT
  r.id,
  ro.id,
  v.first_name,
  v.last_name,
  v.hire_date::DATE
FROM (
  VALUES
    ('Urban Fork', 'Server', 'Emma', 'Carter', '2024-02-12'),
    ('Oak and Ember', 'Cashier', 'Liam', 'Turner', '2023-11-06'),
    ('Market Table', 'Courier', 'Noah', 'Collins', '2025-01-20'),
    ('Sea Salt Kitchen', 'Server', 'Olivia', 'Bennett', '2024-05-14'),
    ('North Garden', 'Chef', 'Ethan', 'Walker', '2022-09-01'),
    ('Riverstone Grill', 'Cashier', 'Ava', 'Mitchell', '2025-03-10'),
    ('Copper Spoon', 'Server', 'Lucas', 'Parker', '2023-07-17'),
    ('Carpathian Plate', 'Courier', 'Mia', 'Evans', '2024-10-22'),
    ('Green Terrace', 'Bartender', 'James', 'Cooper', '2022-12-05'),
    ('Old Town Bistro', 'Server', 'Sophia', 'Reed', '2023-04-03')
) AS v (
  restaurant_name,
  role_name,
  first_name,
  last_name,
  hire_date
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.roles AS ro
  ON ro.name = v.role_name;

-- Додаємо по одній робочій зміні для кожного працівника.
INSERT INTO restaurant.shift_schedules (
  employee_id,
  shift_start,
  shift_end
)
SELECT
  e.id,
  v.shift_start::TIMESTAMPTZ,
  v.shift_end::TIMESTAMPTZ
FROM (
  VALUES
    ('Urban Fork', 'Emma', 'Carter', '2026-07-20 10:00:00+03', '2026-07-20 22:00:00+03'),
    ('Oak and Ember', 'Liam', 'Turner', '2026-07-21 10:00:00+03', '2026-07-21 22:00:00+03'),
    ('Market Table', 'Noah', 'Collins', '2026-07-22 09:00:00+03', '2026-07-22 21:00:00+03'),
    ('Sea Salt Kitchen', 'Olivia', 'Bennett', '2026-07-23 10:00:00+03', '2026-07-23 22:00:00+03'),
    ('North Garden', 'Ethan', 'Walker', '2026-07-24 09:30:00+03', '2026-07-24 21:30:00+03'),
    ('Riverstone Grill', 'Ava', 'Mitchell', '2026-07-25 08:00:00+03', '2026-07-25 20:00:00+03'),
    ('Copper Spoon', 'Lucas', 'Parker', '2026-07-26 11:00:00+03', '2026-07-26 22:00:00+03'),
    ('Carpathian Plate', 'Mia', 'Evans', '2026-07-27 10:00:00+03', '2026-07-27 21:00:00+03'),
    ('Green Terrace', 'James', 'Cooper', '2026-07-28 09:00:00+03', '2026-07-28 21:00:00+03'),
    ('Old Town Bistro', 'Sophia', 'Reed', '2026-07-29 09:00:00+03', '2026-07-29 21:00:00+03')
) AS v (
  restaurant_name,
  first_name,
  last_name,
  shift_start,
  shift_end
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.employees AS e
  ON e.restaurant_id = r.id
  AND e.first_name = v.first_name
  AND e.last_name = v.last_name;

-- Додаємо по одній позиції до кожної категорії меню.
INSERT INTO restaurant.menu_items (
  category_id,
  preparation_time,
  price,
  name
)
SELECT
  c.id,
  v.preparation_time,
  v.price,
  v.name
FROM (
  VALUES
    ('Appetizers', 10, 145.0, 'Garlic Toast'),
    ('Soups', 25, 185.0, 'Roasted Tomato Soup'),
    ('Salads', 12, 230.0, 'Chicken Caesar Salad'),
    ('Main Courses', 30, 320.0, 'Herb-Grilled Chicken Breast'),
    ('Pasta', 22, 275.0, 'Pasta with Tomato Sauce'),
    ('Pizza', 18, 260.0, 'Margherita Pizza'),
    ('Burgers', 20, 295.0, 'Classic Beef Burger'),
    ('Desserts', 15, 165.0, 'Vanilla Panna Cotta'),
    ('Beverages', 5, 75.0, 'Americano Coffee'),
    ('Breakfast', 15, 190.0, 'Potato and Egg Breakfast')
) AS v (
  category_name,
  preparation_time,
  price,
  name
)
JOIN restaurant.categories AS c
  ON c.name = v.category_name;

-- Зв’язуємо кожну страву з її основним інгредієнтом.
INSERT INTO restaurant.menu_item_ingredients (
  menu_item_id,
  ingredient_id,
  quantity
)
SELECT
  mi.id,
  i.id,
  v.quantity
FROM (
  VALUES
    ('Garlic Toast', 'Wheat Flour', 0.12),
    ('Roasted Tomato Soup', 'Tomatoes', 0.3),
    ('Chicken Caesar Salad', 'Romaine Lettuce', 0.12),
    ('Herb-Grilled Chicken Breast', 'Chicken Breast', 0.25),
    ('Pasta with Tomato Sauce', 'Tomatoes', 0.18),
    ('Margherita Pizza', 'Mozzarella Cheese', 0.2),
    ('Classic Beef Burger', 'Ground Beef', 0.2),
    ('Vanilla Panna Cotta', 'Whole Milk', 0.2),
    ('Americano Coffee', 'Coffee Beans', 0.02),
    ('Potato and Egg Breakfast', 'Potatoes', 0.2)
) AS v (
  menu_item_name,
  ingredient_name,
  quantity
)
JOIN restaurant.menu_items AS mi
  ON mi.name = v.menu_item_name
JOIN restaurant.ingredients AS i
  ON i.name = v.ingredient_name;

-- Вказуємо, які інгредієнти продає кожен постачальник.
INSERT INTO restaurant.suppliers_ingredients (
  ingredient_id,
  supplier_id,
  price,
  purchase_unit,
  units_in_base_unit,
  min_size_to_order
)
SELECT
  i.id,
  s.id,
  v.price,
  v.purchase_unit,
  v.units_in_base_unit,
  v.min_size_to_order
FROM (
  VALUES
    ('Golden Grain Supply', 'Wheat Flour', 850.0, 'bag', 25.0, 1.0),
    ('FreshFields Produce', 'Tomatoes', 420.0, 'crate', 10.0, 1.0),
    ('Dairy House Distribution', 'Mozzarella Cheese', 1680.0, 'case', 8.0, 1.0),
    ('Poultry Select', 'Chicken Breast', 1920.0, 'box', 12.0, 1.0),
    ('Prime Meats Company', 'Ground Beef', 2850.0, 'box', 15.0, 1.0),
    ('Green Leaf Farms', 'Romaine Lettuce', 390.0, 'crate', 6.0, 1.0),
    ('Harvest Root Wholesale', 'Potatoes', 460.0, 'sack', 20.0, 1.0),
    ('Mediterranean Oils', 'Olive Oil', 820.0, 'can', 5.0, 1.0),
    ('Roastery Direct', 'Coffee Beans', 3200.0, 'bag', 10.0, 1.0),
    ('Morning Dairy Logistics', 'Whole Milk', 540.0, 'case', 12.0, 1.0)
) AS v (
  supplier_name,
  ingredient_name,
  price,
  purchase_unit,
  units_in_base_unit,
  min_size_to_order
)
JOIN restaurant.suppliers AS s
  ON s.name = v.supplier_name
JOIN restaurant.ingredients AS i
  ON i.name = v.ingredient_name;

-- Додаємо поточні залишки інгредієнтів у ресторанах.
INSERT INTO restaurant.restaurant_inventory (
  restaurant_id,
  ingredient_id,
  quantity
)
SELECT
  r.id,
  i.id,
  v.quantity
FROM (
  VALUES
    ('Urban Fork', 'Wheat Flour', 75.0),
    ('Urban Fork', 'Tomatoes', 40.0),
    ('Oak and Ember', 'Tomatoes', 60.0),
    ('Oak and Ember', 'Mozzarella Cheese', 24.0),
    ('Market Table', 'Romaine Lettuce', 20.0),
    ('Market Table', 'Chicken Breast', 35.0),
    ('Sea Salt Kitchen', 'Chicken Breast', 50.0),
    ('Sea Salt Kitchen', 'Olive Oil', 15.0),
    ('North Garden', 'Tomatoes', 55.0),
    ('North Garden', 'Ground Beef', 30.0),
    ('Riverstone Grill', 'Mozzarella Cheese', 32.0),
    ('Riverstone Grill', 'Wheat Flour', 90.0),
    ('Copper Spoon', 'Ground Beef', 45.0),
    ('Copper Spoon', 'Potatoes', 100.0),
    ('Carpathian Plate', 'Whole Milk', 36.0),
    ('Carpathian Plate', 'Coffee Beans', 12.0),
    ('Green Terrace', 'Coffee Beans', 20.0),
    ('Green Terrace', 'Whole Milk', 40.0),
    ('Old Town Bistro', 'Potatoes', 85.0),
    ('Old Town Bistro', 'Wheat Flour', 70.0)
) AS v (
  restaurant_name,
  ingredient_name,
  quantity
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.ingredients AS i
  ON i.name = v.ingredient_name;

-- Додаємо десять поставок від постачальників.
INSERT INTO restaurant.deliveries (
  supplier_id,
  restaurant_id,
  delivery_date,
  created_at
)
SELECT
  s.id,
  r.id,
  v.delivery_date::DATE,
  v.created_at::TIMESTAMPTZ
FROM (
  VALUES
    ('Golden Grain Supply', 'Urban Fork', '2026-06-02', '2026-06-02 08:15:00+03'),
    ('FreshFields Produce', 'Oak and Ember', '2026-06-03', '2026-06-03 09:20:00+03'),
    ('Dairy House Distribution', 'Market Table', '2026-06-04', '2026-06-04 07:45:00+03'),
    ('Poultry Select', 'Sea Salt Kitchen', '2026-06-05', '2026-06-05 10:10:00+03'),
    ('Prime Meats Company', 'North Garden', '2026-06-06', '2026-06-06 08:30:00+03'),
    ('Green Leaf Farms', 'Riverstone Grill', '2026-06-09', '2026-06-09 09:00:00+03'),
    ('Harvest Root Wholesale', 'Copper Spoon', '2026-06-10', '2026-06-10 11:15:00+03'),
    ('Mediterranean Oils', 'Carpathian Plate', '2026-06-11', '2026-06-11 07:50:00+03'),
    ('Roastery Direct', 'Green Terrace', '2026-06-12', '2026-06-12 10:40:00+03'),
    ('Morning Dairy Logistics', 'Old Town Bistro', '2026-06-13', '2026-06-13 08:05:00+03')
) AS v (
  supplier_name,
  restaurant_name,
  delivery_date,
  created_at
)
JOIN restaurant.suppliers AS s
  ON s.name = v.supplier_name
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name;

-- Додаємо склад і кількість товарів у кожній поставці.
INSERT INTO restaurant.delivery_items (
  delivery_id,
  ingredient_id,
  unit_price,
  purchase_quantity
)
SELECT
  d.id,
  i.id,
  si.price,
  v.purchase_quantity
FROM (
  VALUES
    ('Golden Grain Supply', 'Urban Fork', '2026-06-02', 'Wheat Flour', 2.0),
    ('FreshFields Produce', 'Oak and Ember', '2026-06-03', 'Tomatoes', 3.0),
    ('Dairy House Distribution', 'Market Table', '2026-06-04', 'Mozzarella Cheese', 2.0),
    ('Poultry Select', 'Sea Salt Kitchen', '2026-06-05', 'Chicken Breast', 3.0),
    ('Prime Meats Company', 'North Garden', '2026-06-06', 'Ground Beef', 2.0),
    ('Green Leaf Farms', 'Riverstone Grill', '2026-06-09', 'Romaine Lettuce', 4.0),
    ('Harvest Root Wholesale', 'Copper Spoon', '2026-06-10', 'Potatoes', 2.0),
    ('Mediterranean Oils', 'Carpathian Plate', '2026-06-11', 'Olive Oil', 2.0),
    ('Roastery Direct', 'Green Terrace', '2026-06-12', 'Coffee Beans', 1.0),
    ('Morning Dairy Logistics', 'Old Town Bistro', '2026-06-13', 'Whole Milk', 3.0)
) AS v (
  supplier_name,
  restaurant_name,
  delivery_date,
  ingredient_name,
  purchase_quantity
)
JOIN restaurant.suppliers AS s
  ON s.name = v.supplier_name
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.deliveries AS d
  ON d.supplier_id = s.id
  AND d.restaurant_id = r.id
  AND d.delivery_date = v.delivery_date::DATE
JOIN restaurant.ingredients AS i
  ON i.name = v.ingredient_name
JOIN restaurant.suppliers_ingredients AS si
  ON si.supplier_id = s.id
  AND si.ingredient_id = i.id;

-- Додаємо десять завершених замовлень різних типів.
INSERT INTO restaurant.orders (
  restaurant_id,
  customer_id,
  order_type_id,
  delivery_address,
  status,
  ordered_at
)
SELECT
  r.id,
  c.id,
  ot.id,
  v.delivery_address,
  v.status,
  v.ordered_at::TIMESTAMPTZ
FROM (
  VALUES
    ('Urban Fork', '+380671110001', 'dine_in', NULL, 'completed', '2026-07-20 18:10:00+03'),
    ('Oak and Ember', '+380671110002', 'takeaway', NULL, 'completed', '2026-07-21 12:30:00+03'),
    ('Market Table', '+380671110003', 'delivery', '5 Rynok Square, Lviv', 'completed', '2026-07-22 19:00:00+03'),
    ('Sea Salt Kitchen', '+380671110004', 'dine_in', NULL, 'completed', '2026-07-23 20:15:00+03'),
    ('North Garden', '+380671110005', 'delivery', '55 Sumska Street, Kharkiv', 'completed', '2026-07-24 18:45:00+03'),
    ('Riverstone Grill', '+380671110006', 'takeaway', NULL, 'completed', '2026-07-25 13:20:00+03'),
    ('Copper Spoon', '+380671110007', 'dine_in', NULL, 'completed', '2026-07-26 19:10:00+03'),
    ('Carpathian Plate', '+380671110008', 'delivery', '32 Nezalezhnosti Street, Ivano-Frankivsk', 'completed', '2026-07-27 17:40:00+03'),
    ('Green Terrace', '+380671110009', 'takeaway', NULL, 'completed', '2026-07-28 09:30:00+03'),
    ('Old Town Bistro', '+380671110010', 'dine_in', NULL, 'completed', '2026-07-29 10:00:00+03')
) AS v (
  restaurant_name,
  phone_number,
  order_type_code,
  delivery_address,
  status,
  ordered_at
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.customers AS c
  ON c.phone_number = v.phone_number
JOIN restaurant.order_types AS ot
  ON ot.code = v.order_type_code;

-- Додаємо по одній позиції до кожного замовлення.
INSERT INTO restaurant.order_items (
  order_id,
  menu_item_id,
  quantity,
  price
)
SELECT
  o.id,
  mi.id,
  v.quantity,
  mi.price
FROM (
  VALUES
    ('+380671110001', 'Garlic Toast', 2),
    ('+380671110002', 'Roasted Tomato Soup', 1),
    ('+380671110003', 'Chicken Caesar Salad', 2),
    ('+380671110004', 'Herb-Grilled Chicken Breast', 1),
    ('+380671110005', 'Pasta with Tomato Sauce', 2),
    ('+380671110006', 'Margherita Pizza', 1),
    ('+380671110007', 'Classic Beef Burger', 2),
    ('+380671110008', 'Vanilla Panna Cotta', 1),
    ('+380671110009', 'Americano Coffee', 3),
    ('+380671110010', 'Potato and Egg Breakfast', 2)
) AS v (
  phone_number,
  menu_item_name,
  quantity
)
JOIN restaurant.customers AS c
  ON c.phone_number = v.phone_number
JOIN restaurant.orders AS o
  ON o.customer_id = c.id
JOIN restaurant.menu_items AS mi
  ON mi.name = v.menu_item_name;

-- Додаємо по одному відгуку до кожного замовлення.
INSERT INTO restaurant.feedbacks (
  order_id,
  served_by_employee_id,
  rating,
  comment
)
SELECT
  o.id,
  e.id,
  v.rating,
  v.comment
FROM (
  VALUES
    ('+380671110001', 'Emma', 'Carter', 5, 'The appetizer was fresh and the service was friendly.'),
    ('+380671110002', 'Liam', 'Turner', 4, 'The pickup order was ready on time.'),
    ('+380671110003', 'Noah', 'Collins', 5, 'The delivery arrived quickly and the salad was fresh.'),
    ('+380671110004', 'Olivia', 'Bennett', 5, 'The chicken was well cooked and the atmosphere was pleasant.'),
    ('+380671110005', 'Ethan', 'Walker', 4, 'The pasta was tasty and still warm on arrival.'),
    ('+380671110006', 'Ava', 'Mitchell', 5, 'The pizza was ready at the promised time.'),
    ('+380671110007', 'Lucas', 'Parker', 4, 'The burger was juicy and the staff were helpful.'),
    ('+380671110008', 'Mia', 'Evans', 5, 'The dessert was carefully packed and delivered on time.'),
    ('+380671110009', 'James', 'Cooper', 4, 'The coffee was good and the pickup process was simple.'),
    ('+380671110010', 'Sophia', 'Reed', 5, 'The breakfast was filling and the service was attentive.')
) AS v (
  phone_number,
  employee_first_name,
  employee_last_name,
  rating,
  comment
)
JOIN restaurant.customers AS c
  ON c.phone_number = v.phone_number
JOIN restaurant.orders AS o
  ON o.customer_id = c.id
JOIN restaurant.employees AS e
  ON e.restaurant_id = o.restaurant_id
  AND e.first_name = v.employee_first_name
  AND e.last_name = v.employee_last_name;

-- Додаємо десять бронювань клієнтів.
INSERT INTO restaurant.reservations (
  restaurant_id,
  customer_id,
  reservation_start,
  reservation_end,
  guests,
  status,
  comment
)
SELECT
  r.id,
  c.id,
  v.reservation_start::TIMESTAMPTZ,
  v.reservation_end::TIMESTAMPTZ,
  v.guests,
  v.status,
  v.comment
FROM (
  VALUES
    ('Urban Fork', '+380671110001', '2026-08-07 18:00:00+03', '2026-08-07 20:00:00+03', 2, 'confirmed', 'Window table requested.'),
    ('Oak and Ember', '+380671110002', '2026-08-08 19:00:00+03', '2026-08-08 21:00:00+03', 4, 'confirmed', 'Birthday dinner.'),
    ('Market Table', '+380671110003', '2026-08-09 17:30:00+03', '2026-08-09 19:00:00+03', 5, 'pending', 'A quiet table is preferred.'),
    ('Sea Salt Kitchen', '+380671110004', '2026-08-10 20:00:00+03', '2026-08-10 22:00:00+03', 4, 'confirmed', 'Terrace seating requested.'),
    ('North Garden', '+380671110005', '2026-08-11 18:30:00+03', '2026-08-11 20:30:00+03', 6, 'pending', 'Family dinner.'),
    ('Riverstone Grill', '+380671110006', '2026-08-12 19:00:00+03', '2026-08-12 21:00:00+03', 4, 'confirmed', 'River-view seating requested.'),
    ('Copper Spoon', '+380671110007', '2026-08-13 13:00:00+03', '2026-08-13 14:30:00+03', 3, 'confirmed', 'Business lunch.'),
    ('Carpathian Plate', '+380671110008', '2026-08-14 18:00:00+03', '2026-08-14 20:00:00+03', 5, 'pending', 'Garden-area table requested.'),
    ('Green Terrace', '+380671110009', '2026-08-15 17:00:00+03', '2026-08-15 18:30:00+03', 4, 'confirmed', 'Terrace table requested.'),
    ('Old Town Bistro', '+380671110010', '2026-08-16 10:00:00+03', '2026-08-16 11:30:00+03', 8, 'pending', 'Breakfast reservation.')
) AS v (
  restaurant_name,
  phone_number,
  reservation_start,
  reservation_end,
  guests,
  status,
  comment
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.customers AS c
  ON c.phone_number = v.phone_number;

-- Прив’язуємо кожне бронювання до столу того самого ресторану.
INSERT INTO restaurant.reservation_tables (
  reservation_id,
  table_id,
  restaurant_id
)
SELECT
  res.id,
  rt.id,
  r.id
FROM (
  VALUES
    ('Urban Fork', '+380671110001', '2026-08-07 18:00:00+03', 1),
    ('Oak and Ember', '+380671110002', '2026-08-08 19:00:00+03', 1),
    ('Market Table', '+380671110003', '2026-08-09 17:30:00+03', 1),
    ('Sea Salt Kitchen', '+380671110004', '2026-08-10 20:00:00+03', 1),
    ('North Garden', '+380671110005', '2026-08-11 18:30:00+03', 1),
    ('Riverstone Grill', '+380671110006', '2026-08-12 19:00:00+03', 1),
    ('Copper Spoon', '+380671110007', '2026-08-13 13:00:00+03', 1),
    ('Carpathian Plate', '+380671110008', '2026-08-14 18:00:00+03', 1),
    ('Green Terrace', '+380671110009', '2026-08-15 17:00:00+03', 1),
    ('Old Town Bistro', '+380671110010', '2026-08-16 10:00:00+03', 1)
) AS v (
  restaurant_name,
  phone_number,
  reservation_start,
  table_number
)
JOIN restaurant.restaurants AS r
  ON r.name = v.restaurant_name
JOIN restaurant.customers AS c
  ON c.phone_number = v.phone_number
JOIN restaurant.reservations AS res
  ON res.restaurant_id = r.id
  AND res.customer_id = c.id
  AND res.reservation_start = v.reservation_start::TIMESTAMPTZ
JOIN restaurant.restaurant_tables AS rt
  ON rt.restaurant_id = r.id
  AND rt.table_number = v.table_number;
