CREATE schema restaurant;

CREATE OR REPLACE FUNCTION restaurant.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
NEW.updated_at = CURRENT_TIMESTAMP;
RETURN NEW;
END;
$$;


CREATE TABLE restaurant.restaurants(
  id BIGSERIAL PRIMARY KEY,
  location VARCHAR(255)  NOT NULL,
  name VARCHAR(50) NOT NULL,
  phone_number VARCHAR(50) NOT NULL,
  timezone VARCHAR(50) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER tgr_restaurants_updated_at
BEFORE UPDATE
ON restaurant.restaurants
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE UNIQUE INDEX uq_restaurants_name_location_lower
ON restaurant.restaurants (LOWER(TRIM(name)), LOWER(TRIM(location)));

CREATE TABLE restaurant.customers(
  id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  phone_number VARCHAR(50) NOT NULL,
  address VARCHAR(255) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX uq_customers_phone_number_trim
ON restaurant.customers(TRIM(phone_number));

CREATE TRIGGER tgr_customers_updated_at
BEFORE UPDATE
ON restaurant.customers
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.roles(
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE UNIQUE INDEX uq_roles_name_lower
ON restaurant.roles (LOWER(TRIM(name)));

CREATE TABLE restaurant.categories (
  id BIGSERIAL PRIMARY KEY,
  name varchar(50) NOT NULL
);

CREATE UNIQUE INDEX uq_categories_name_lower
ON restaurant.categories (LOWER(TRIM(name)));

CREATE TABLE restaurant.ingredients(
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(50)  NOT NULL,
  base_unit VARCHAR(10) NOT NULL
);

CREATE UNIQUE INDEX uq_ingredients_name_lower
ON restaurant.ingredients (LOWER(TRIM(name)));

CREATE TABLE restaurant.suppliers (
  id BIGSERIAL PRIMARY KEY,
  name varchar(255) NOT NULL,
  phone_number varchar(50) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER tgr_suppliers_updated_at
BEFORE UPDATE
ON restaurant.suppliers
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE UNIQUE INDEX uq_suppliers_name_lower
ON restaurant.suppliers (LOWER(TRIM(name)));

CREATE TABLE restaurant.order_types(
  id BIGSERIAL PRIMARY KEY,
  code VARCHAR(20) NOT NULL,
  name VARCHAR(20) NOT NULL,
   CHECK(
    (name = 'У ресторані' AND code = 'dine_in')
    OR 
    (name = 'Самовивіз' AND CODE = 'takeaway')
    OR 
    (name ='Доставка' AND code = 'delivery')) 
);

CREATE UNIQUE INDEX uq_order_types_code_lower
ON restaurant.order_types (LOWER(TRIM(code)));

CREATE UNIQUE INDEX uq_order_types_name_lower
ON restaurant.order_types (LOWER(TRIM(name)));

CREATE TABLE restaurant.restaurant_working_hours(
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
  day_of_week SMALLINT NOT NULL CHECK(day_of_week BETWEEN 1 AND 7),
  opening_time TIME,
  closing_time TIME,
  is_closed BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY(restaurant_id, day_of_week),
  CHECK ((is_closed = TRUE AND opening_time IS NULL AND closing_time IS NULL)
  OR (is_closed = FALSE AND opening_time IS NOT NULL AND closing_time IS NOT NULL))
);

CREATE TABLE restaurant.restaurant_tables (
  id BIGSERIAL PRIMARY KEY,
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
  table_number INTEGER NOT NULL CHECK(table_number > 0),
  capacity INTEGER NOT NULL CHECK(capacity > 0),
  seating_area VARCHAR(50) NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(restaurant_id, table_number),
  UNIQUE(id, restaurant_id)
);

CREATE TRIGGER tgr_restaurant_tables_updated_at
BEFORE UPDATE
ON restaurant.restaurant_tables
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.employees(
    id BIGSERIAL PRIMARY KEY,
    restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
    role_id BIGINT REFERENCES restaurant.roles(id) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR (100) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER tgr_employees_updated_at
BEFORE UPDATE
ON restaurant.employees
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.shift_schedules(
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES restaurant.employees(id) NOT NULL,
    shift_start TIMESTAMPTZ NOT NULL,
    shift_end TIMESTAMPTZ NOT NULL,
    CHECK (shift_end > shift_start)
);

CREATE INDEX idx_employee_restaurant
ON restaurant.employees(restaurant_id);

CREATE INDEX idx_employee_role
ON restaurant.employees(role_id);

CREATE INDEX idx_shift_employee
ON restaurant.shift_schedules(employee_id);

CREATE TABLE restaurant.menu_items (
  id BIGSERIAL PRIMARY KEY,
  category_id BIGINT REFERENCES restaurant.categories(id) NOT NULL,
  preparation_time integer NOT NULL CHECK(preparation_time > 0),
  price numeric(10, 2) NOT NULL CONSTRAINT chk_price_positive CHECK (price >= 0),
  name varchar(255) NOT NULL
);

CREATE TABLE restaurant.menu_item_ingredients(
  menu_item_id BIGINT REFERENCES restaurant.menu_items(id) NOT NULL,
  ingredient_id BIGINT REFERENCES restaurant.ingredients(id) NOT NULL,
  quantity NUMERIC(10,2) CHECK (quantity > 0)  NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(menu_item_id, ingredient_id)
);

CREATE TRIGGER tgr_menu_item_ingredients_updated_at
BEFORE UPDATE
ON restaurant.menu_item_ingredients
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

-----------------------------------------------

CREATE TABLE restaurant.restaurant_inventory(
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id)  NOT NULL,
  ingredient_id BIGINT REFERENCES restaurant.ingredients(id) NOT NULL,
  quantity NUMERIC(10,2) CHECK (quantity >= 0)  NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(restaurant_id, ingredient_id)
);

CREATE TRIGGER tgr_restaurant_inventory_updated_at
BEFORE UPDATE
ON restaurant.restaurant_inventory
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.suppliers_ingredients (
  ingredient_id BIGINT REFERENCES restaurant.ingredients(id) NOT NULL,
  supplier_id BIGINT REFERENCES restaurant.suppliers(id) NOT NULL,
  price NUMERIC(10, 2) CONSTRAINT chk_price_positive CHECK (price > 0) NOT NULL,
  purchase_unit VARCHAR(20) NOT NULL,
  units_in_base_unit NUMERIC(10,2) NOT NULL CHECK(units_in_base_unit > 0),
  min_size_to_order NUMERIC(10, 2) NOT NULL CHECK (min_size_to_order > 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(supplier_id, ingredient_id)
);

CREATE TRIGGER tgr_suppliers_ingredients_updated_at
BEFORE UPDATE
ON restaurant.suppliers_ingredients
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.deliveries(
  id BIGSERIAL PRIMARY KEY,
  supplier_id BIGINT REFERENCES restaurant.suppliers(id) NOT NULL,
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
  delivery_date DATE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER tgr_deliveries_updated_at
BEFORE UPDATE
ON restaurant.deliveries
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.delivery_items(
  delivery_id BIGINT REFERENCES restaurant.deliveries(id) NOT NULL,
  ingredient_id BIGINT REFERENCES restaurant.ingredients(id) NOT NULL,
  unit_price NUMERIC(10,2) NOT NULL CHECK(unit_price >0),
  purchase_quantity NUMERIC(10,2) NOT NULL CHECK(purchase_quantity > 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(delivery_id, ingredient_id)
);

CREATE TRIGGER tgr_delivery_items_update_at
BEFORE UPDATE
ON restaurant.delivery_items
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.orders(
  id BIGSERIAL PRIMARY KEY,
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
  customer_id BIGINT REFERENCES restaurant.customers(id) NOT NULL,
  order_type_id BIGINT REFERENCES restaurant.order_types(id) NOT NULL,
  delivery_address VARCHAR(255),
  status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK(status IN('pending', 'confirmed', 'preparing', 'ready', 'delivering', 'completed', 'cancelled')),
  ordered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER tgr_orders_update_at
BEFORE UPDATE
ON restaurant.orders
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.order_items(
  order_id BIGINT REFERENCES restaurant.orders(id) ON DELETE CASCADE NOT NULL,
  menu_item_id BIGINT REFERENCES restaurant.menu_items(id) NOT NULL,
  quantity SMALLINT NOT NULL CHECK(quantity > 0),
  price NUMERIC(10,2) NOT NULL CHECK(price >= 0),
  PRIMARY KEY(order_id, menu_item_id)
);

CREATE TABLE restaurant.feedbacks(
  id BIGSERIAL PRIMARY KEY,
  order_id BIGINT REFERENCES restaurant.orders(id) NOT NULL,
  served_by_employee_id BIGINT REFERENCES restaurant.employees(id),
  rating SMALLINT NOT NULL CHECK(rating BETWEEN 1 AND 5),
  comment TEXT,
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL,
  CONSTRAINT uq_feedbacks_order UNIQUE(order_id)
);

CREATE TRIGGER tgr_feedbacks_update_at
BEFORE UPDATE
ON restaurant.feedbacks
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();


CREATE TABLE restaurant.reservations(
  id BIGSERIAL PRIMARY KEY,
  restaurant_id BIGINT REFERENCES restaurant.restaurants(id) NOT NULL,
  customer_id BIGINT REFERENCES restaurant.customers(id) NOT NULL,
  reservation_start TIMESTAMPTZ NOT NULL,
  reservation_end TIMESTAMPTZ NOT NULL,
  CHECK(reservation_end > reservation_start),
  guests INTEGER NOT NULL CHECK(guests > 0),
  status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK(status IN('pending', 'confirmed', 'seated', 'completed', 'cancelled', 'no_show')),
  comment TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(id, restaurant_id)
);

CREATE TRIGGER tgr_reservations_updated_at
BEFORE UPDATE
ON restaurant.reservations
FOR EACH ROW
EXECUTE FUNCTION restaurant.set_updated_at();

CREATE TABLE restaurant.reservation_tables(
  reservation_id BIGINT NOT NULL,
  table_id BIGINT NOT NULL,
  restaurant_id BIGINT NOT NULL,
  PRIMARY KEY(reservation_id, table_id),
  CONSTRAINT fk_reservation_tables_reservation FOREIGN KEY (reservation_id, restaurant_id) REFERENCES restaurant.reservations(id, restaurant_id) ON DELETE CASCADE,
  CONSTRAINT fk_reservation_tables_table FOREIGN KEY (table_id, restaurant_id) REFERENCES restaurant.restaurant_tables(id, restaurant_id)
);

CREATE INDEX idx_reservation_tables_table
ON restaurant.reservation_tables(table_id);