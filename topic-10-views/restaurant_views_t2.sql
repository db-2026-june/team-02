-- =====================================================
-- ІНГРЕДІЄНТИ, ЗАЛИШКИ, ПОСТАВКИ ТА ГРАФІК РОБОТИ
-- =====================================================

-- Показує основну інформацію про інгредієнти.
CREATE OR REPLACE VIEW restaurant.vw_ingredients_basic_info AS
SELECT
  name,
  base_unit
FROM restaurant.ingredients;


-- Показує дні, коли ресторани зачинені.
CREATE OR REPLACE VIEW restaurant.vw_closed_working_days AS
SELECT
  restaurant_id,
  day_of_week,
  is_closed
FROM restaurant.restaurant_working_hours
WHERE is_closed = TRUE;


-- Показує інгредієнти, яких залишилось 10 одиниць або менше.
CREATE OR REPLACE VIEW restaurant.vw_low_inventory AS
SELECT
  restaurant_id,
  ingredient_id,
  quantity
FROM restaurant.restaurant_inventory
WHERE quantity <= 10.00;


-- VIEW з JOIN.
-- Показує детальну інформацію про поставки та доставлені інгредієнти.
CREATE OR REPLACE VIEW restaurant.vw_delivery_details AS
SELECT
  d.id AS delivery_id,
  d.delivery_date,
  d.restaurant_id,
  d.supplier_id,
  di.ingredient_id,
  i.name AS ingredient_name,
  di.unit_price,
  di.purchase_quantity
FROM restaurant.deliveries AS d
JOIN restaurant.delivery_items AS di
ON d.id = di.delivery_id
JOIN restaurant.ingredients AS i
ON i.id = di.ingredient_id;


-- VIEW з підзапитом.
-- Показує залишки, кількість яких більша за середню по всіх ресторанах.
CREATE OR REPLACE VIEW restaurant.vw_inventory_above_average AS
SELECT
  restaurant_id,
  ingredient_id,
  quantity
FROM restaurant.restaurant_inventory
WHERE quantity > (
  SELECT AVG(quantity)
  FROM restaurant.restaurant_inventory
);


-- VIEW з UNION ALL.
-- Показує статус кожного робочого дня ресторану.
CREATE OR REPLACE VIEW restaurant.vw_working_day_status AS
SELECT
  restaurant_id,
  day_of_week,
  'Closed' AS status
FROM restaurant.restaurant_working_hours
WHERE is_closed = TRUE

UNION ALL

SELECT
  restaurant_id,
  day_of_week,
  'Open' AS status
FROM restaurant.restaurant_working_hours
WHERE is_closed = FALSE;


-- VIEW на основі іншого VIEW.
-- Показує коротку статистику поставок для кожного інгредієнта.
CREATE OR REPLACE VIEW restaurant.vw_delivery_summary AS
SELECT
  ingredient_id,
  ingredient_name,
  COUNT(DISTINCT delivery_id) AS delivery_count,
  AVG(unit_price) AS average_unit_price,
  SUM(purchase_quantity) AS total_purchase_quantity
FROM restaurant.vw_delivery_details
GROUP BY
  ingredient_id,
  ingredient_name;


-- VIEW з CHECK OPTION.
-- Показує дні, коли ресторани працюють.
CREATE OR REPLACE VIEW restaurant.vw_open_working_days AS
SELECT
  restaurant_id,
  day_of_week,
  opening_time,
  closing_time,
  is_closed
FROM restaurant.restaurant_working_hours
WHERE is_closed = FALSE
WITH CHECK OPTION;


-- =====================================================
-- КЛІЄНТИ, ЗАМОВЛЕННЯ ТА ВІДГУКИ
-- =====================================================

-- Вертикальне VIEW.
-- Показує лише контактні дані клієнтів.
CREATE OR REPLACE VIEW restaurant.vw_customer_contacts AS
SELECT
  first_name,
  last_name,
  phone_number,
  address
FROM restaurant.customers;


-- Горизонтальне VIEW.
-- Показує лише активних клієнтів.
CREATE OR REPLACE VIEW restaurant.vw_active_customers AS
SELECT *
FROM restaurant.customers
WHERE is_active = TRUE;


-- Змішане VIEW.
-- Показує позитивні відгуки з коментарями.
CREATE OR REPLACE VIEW restaurant.vw_positive_feedbacks AS
SELECT
  id,
  order_id,
  served_by_employee_id,
  rating,
  comment,
  created_at
FROM restaurant.feedbacks
WHERE rating >= 4
  AND comment IS NOT NULL;


-- VIEW з JOIN.
-- Показує замовлення разом з даними клієнта, типом замовлення та позиціями.
CREATE OR REPLACE VIEW restaurant.vw_order_details AS
SELECT
  o.id AS order_id,
  c.id AS customer_id,
  c.first_name,
  c.last_name,
  c.phone_number,
  ot.code AS order_type_code,
  ot.name AS order_type_name,
  o.restaurant_id,
  o.delivery_address,
  o.status,
  o.ordered_at,
  oi.menu_item_id,
  oi.quantity,
  oi.price AS unit_price,
  oi.quantity * oi.price AS line_total,
  f.rating,
  f.comment AS feedback_comment
FROM restaurant.orders AS o
JOIN restaurant.customers AS c
ON o.customer_id = c.id
JOIN restaurant.order_types AS ot
ON o.order_type_id = ot.id
JOIN restaurant.order_items AS oi
ON o.id = oi.order_id
LEFT JOIN restaurant.feedbacks AS f
ON o.id = f.order_id;


-- VIEW з підзапитом.
-- Показує позиції замовлень, ціна яких вища за середню.
CREATE OR REPLACE VIEW restaurant.vw_order_items_above_avg_price AS
SELECT
  order_id,
  menu_item_id,
  quantity,
  price
FROM restaurant.order_items
WHERE price > (
  SELECT AVG(price)
  FROM restaurant.order_items
);


-- VIEW з UNION ALL.
-- Розділяє замовлення на завершені та активні.
CREATE OR REPLACE VIEW restaurant.vw_order_status_summary AS
SELECT
  id,
  restaurant_id,
  customer_id,
  order_type_id,
  status,
  ordered_at,
  'Archived' AS category
FROM restaurant.orders
WHERE status IN ('completed', 'cancelled')

UNION ALL

SELECT
  id,
  restaurant_id,
  customer_id,
  order_type_id,
  status,
  ordered_at,
  'Active' AS category
FROM restaurant.orders
WHERE status IN ('pending', 'confirmed', 'preparing', 'ready', 'delivering');


-- VIEW на основі іншого VIEW.
-- Показує кількість замовлень, позицій та витрати кожного клієнта.
CREATE OR REPLACE VIEW restaurant.vw_customer_order_summary AS
SELECT
  customer_id,
  first_name,
  last_name,
  COUNT(DISTINCT order_id) AS total_orders,
  SUM(quantity) AS total_items,
  SUM(line_total) AS total_spent
FROM restaurant.vw_order_details
GROUP BY
  customer_id,
  first_name,
  last_name;


-- VIEW з CHECK OPTION.
-- Дозволяє працювати через VIEW тільки з активними клієнтами.
CREATE OR REPLACE VIEW restaurant.vw_updatable_active_customers AS
SELECT
  id,
  first_name,
  last_name,
  phone_number,
  address,
  is_active,
  created_at,
  updated_at
FROM restaurant.customers
WHERE is_active = TRUE
WITH CHECK OPTION;


-- =====================================================
-- РЕСТОРАНИ, СТОЛИ ТА БРОНЮВАННЯ
-- =====================================================

-- Вертикальне VIEW.
-- Показує контактну інформацію ресторанів.
CREATE OR REPLACE VIEW restaurant.vw_restaurant_contacts AS
SELECT
  name,
  location,
  phone_number
FROM restaurant.restaurants;


-- Горизонтальне VIEW.
-- Показує лише активні ресторани.
CREATE OR REPLACE VIEW restaurant.vw_active_restaurants AS
SELECT *
FROM restaurant.restaurants
WHERE is_active = TRUE;


-- Змішане VIEW.
-- Показує активні столи на чотири і більше гостей.
CREATE OR REPLACE VIEW restaurant.vw_active_large_tables AS
SELECT
  restaurant_id,
  table_number,
  capacity,
  seating_area
FROM restaurant.restaurant_tables
WHERE is_active = TRUE
  AND capacity >= 4;


-- VIEW з JOIN.
-- Показує бронювання разом з рестораном та призначеним столом.
CREATE OR REPLACE VIEW restaurant.vw_reservation_details AS
SELECT
  r.id AS reservation_id,
  res.name AS restaurant_name,
  r.customer_id,
  r.guests,
  r.reservation_start,
  r.reservation_end,
  r.status,
  rt.table_number,
  rt.seating_area
FROM restaurant.reservations AS r
JOIN restaurant.restaurants AS res
ON r.restaurant_id = res.id
JOIN restaurant.reservation_tables AS rtab
ON r.id = rtab.reservation_id
AND r.restaurant_id = rtab.restaurant_id
JOIN restaurant.restaurant_tables AS rt
ON rtab.table_id = rt.id
AND rtab.restaurant_id = rt.restaurant_id;


-- VIEW з підзапитом.
-- Показує столи, місткість яких більша за середню в їх ресторані.
CREATE OR REPLACE VIEW restaurant.vw_above_avg_capacity_tables AS
SELECT
  rt.id,
  rt.restaurant_id,
  rt.table_number,
  rt.capacity,
  rt.seating_area
FROM restaurant.restaurant_tables AS rt
WHERE rt.capacity > (
  SELECT AVG(sub_rt.capacity)
  FROM restaurant.restaurant_tables AS sub_rt
  WHERE sub_rt.restaurant_id = rt.restaurant_id
);


-- VIEW з UNION ALL.
-- Розділяє бронювання на завершені та активні.
CREATE OR REPLACE VIEW restaurant.vw_reservation_status_summary AS
SELECT
  id,
  restaurant_id,
  customer_id,
  reservation_start,
  status,
  'Archived' AS category
FROM restaurant.reservations
WHERE status IN ('completed', 'cancelled', 'no_show')

UNION ALL

SELECT
  id,
  restaurant_id,
  customer_id,
  reservation_start,
  status,
  'Active' AS category
FROM restaurant.reservations
WHERE status IN ('pending', 'confirmed', 'seated');


-- VIEW на основі іншого VIEW.
-- Показує кількість бронювань і гостей для кожного ресторану.
CREATE OR REPLACE VIEW restaurant.vw_restaurant_reservation_counts AS
SELECT
  restaurant_name,
  COUNT(*) AS total_reservations,
  SUM(guests) AS total_guests
FROM (
  SELECT DISTINCT
    reservation_id,
    restaurant_name,
    guests
  FROM restaurant.vw_reservation_details
) AS reservation_data
GROUP BY restaurant_name;


-- VIEW з CHECK OPTION.
-- Дозволяє працювати через VIEW тільки з активними столами.
CREATE OR REPLACE VIEW restaurant.vw_updatable_active_tables AS
SELECT
  id,
  restaurant_id,
  table_number,
  capacity,
  seating_area,
  is_active
FROM restaurant.restaurant_tables
WHERE is_active = TRUE
WITH CHECK OPTION;


-- =====================================================
-- ПРАЦІВНИКИ, РОЛІ ТА ЗМІНИ
-- =====================================================

-- VIEW з JOIN.
-- Показує працівника та його роль.
CREATE OR REPLACE VIEW restaurant.employee_roles AS
SELECT
  e.id AS employee_id,
  e.first_name,
  e.last_name,
  r.name AS role_name
FROM restaurant.employees AS e
JOIN restaurant.roles AS r
ON e.role_id = r.id;


-- Горизонтальне VIEW з підзапитом.
-- Показує лише працівників з роллю Waiter.
CREATE OR REPLACE VIEW restaurant.waiters AS
SELECT *
FROM restaurant.employees
WHERE role_id = (
  SELECT id
  FROM restaurant.roles
  WHERE name = 'Waiter'
);


-- VIEW з JOIN.
-- Показує працівника, його роль та графік зміни.
CREATE OR REPLACE VIEW restaurant.employee_shift_schedule AS
SELECT
  e.id AS employee_id,
  e.first_name,
  e.last_name,
  r.name AS role_name,
  s.shift_start,
  s.shift_end
FROM restaurant.employees AS e
JOIN restaurant.roles AS r
ON e.role_id = r.id
JOIN restaurant.shift_schedules AS s
ON e.id = s.employee_id;


-- VIEW з підзапитом.
-- Показує активних працівників, які мають більше змін за середню кількість.
CREATE OR REPLACE VIEW restaurant.active_employees AS
SELECT *
FROM restaurant.employees AS e
WHERE e.is_active = TRUE
  AND e.id IN (
    SELECT employee_id
    FROM restaurant.shift_schedules
    GROUP BY employee_id
    HAVING COUNT(*) > (
      SELECT AVG(shift_count)
      FROM (
        SELECT COUNT(*) AS shift_count
        FROM restaurant.shift_schedules
        GROUP BY employee_id
      ) AS shift_stats
    )
  );


-- VIEW з UNION.
-- Об'єднує імена працівників та назви ролей в один список.
CREATE OR REPLACE VIEW restaurant.people_and_roles AS
SELECT
  first_name || ' ' || last_name AS name
FROM restaurant.employees

UNION

SELECT
  name
FROM restaurant.roles;


-- =====================================================
-- МЕНЮ, ІНГРЕДІЄНТИ ТА ПОСТАЧАЛЬНИКИ
-- =====================================================

-- Вертикальне VIEW.
-- Показує кухарю назву страви та час її приготування.
CREATE OR REPLACE VIEW restaurant.kitchen_menu AS
SELECT
  name,
  preparation_time
FROM restaurant.menu_items;


-- Горизонтальне VIEW.
-- Показує позиції меню ціною до 200 грн.
CREATE OR REPLACE VIEW restaurant.cheap_menu_items AS
SELECT *
FROM restaurant.menu_items
WHERE price <= 200;


-- Змішане VIEW з CHECK OPTION.
-- Показує страви, які готуються не довше 15 хвилин.
CREATE OR REPLACE VIEW restaurant.quick_menu_items AS
SELECT
  name,
  price,
  preparation_time
FROM restaurant.menu_items
WHERE preparation_time <= 15
WITH CHECK OPTION;


-- VIEW з JOIN.
-- Показує інгредієнт, постачальника, ціну та контактний номер.
CREATE OR REPLACE VIEW restaurant.order_ingredients_details AS
SELECT
  i.name AS ingredient_name,
  si.price,
  si.purchase_unit,
  si.units_in_base_unit,
  i.base_unit,
  s.name AS supplier_name,
  s.phone_number
FROM restaurant.ingredients AS i
JOIN restaurant.suppliers_ingredients AS si
ON si.ingredient_id = i.id
JOIN restaurant.suppliers AS s
ON s.id = si.supplier_id;


-- VIEW з підзапитом.
-- Показує позиції меню, ціна яких вища за середню.
CREATE OR REPLACE VIEW restaurant.expensive_menu_items AS
SELECT *
FROM restaurant.menu_items
WHERE price > (
  SELECT AVG(price)
  FROM restaurant.menu_items
);


-- VIEW з UNION.
-- Об'єднує назви страв та інгредієнтів в один список.
CREATE OR REPLACE VIEW restaurant.all_names AS
SELECT
  name
FROM restaurant.menu_items

UNION

SELECT
  name
FROM restaurant.ingredients;


-- VIEW на основі іншого VIEW.
-- Показує назву та ціну страв, які швидко готуються.
CREATE OR REPLACE VIEW restaurant.quick_menu_prices AS
SELECT
  name,
  price
FROM restaurant.quick_menu_items;
