-- FUNCTIONS

-- Рахує загальну суму замовлення.

CREATE OR REPLACE FUNCTION restaurant.fn_calculate_order_total(p_order_id BIGINT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_order_total NUMERIC;
BEGIN
    SELECT COALESCE(SUM(oi.quantity * oi.price), 0)
    INTO v_order_total
    FROM restaurant.order_items AS oi
    WHERE oi.order_id = p_order_id;
    RETURN v_order_total;
END;
$$;

-- Перевірка загальної суми замовлення.
-- SELECT restaurant.fn_calculate_order_total(1);


-- Перевіряє, чи працює ресторан у вказаний день і час.

CREATE OR REPLACE FUNCTION restaurant.fn_is_restaurant_open(p_restaurant_id BIGINT, p_day_of_week SMALLINT, p_check_time TIME)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
DECLARE
    v_is_open BOOLEAN;
BEGIN
    IF p_day_of_week NOT BETWEEN 1 AND 7 THEN
    RAISE EXCEPTION 'Day of week must be between 1 and 7';
    END IF;

    SELECT EXISTS (
    SELECT 1
    FROM restaurant.restaurant_working_hours AS rwh
    WHERE rwh.restaurant_id = p_restaurant_id
    AND rwh.day_of_week = p_day_of_week
    AND rwh.is_closed = FALSE
    AND p_check_time >= rwh.opening_time
    AND p_check_time < rwh.closing_time
    )
    INTO v_is_open;

    RETURN v_is_open;
END;
$$;

-- Перевірка графіка роботи ресторану.
-- SELECT restaurant.fn_is_restaurant_open(1, 2, TIME '14:00');


-- Повертає середню оцінку ресторану.

CREATE OR REPLACE FUNCTION restaurant.fn_get_restaurant_average_rating(p_restaurant_id BIGINT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_avg_rating NUMERIC;
BEGIN
    SELECT ROUND(AVG(f.rating), 2)
    INTO v_avg_rating
    FROM restaurant.feedbacks AS f
    JOIN restaurant.orders AS o
        ON o.id = f.order_id
    WHERE o.restaurant_id = p_restaurant_id;

    RETURN v_avg_rating;
END;
$$;

-- Перевірка середньої оцінки ресторану.
-- SELECT restaurant.fn_get_restaurant_average_rating(1);



-- INSERT PROCEDURES

-- Додає інгредієнт до списку товарів постачальника.

CREATE OR REPLACE PROCEDURE restaurant.sp_add_supplier_ingredient(p_supplier_id BIGINT, p_ingredient_id BIGINT, p_price NUMERIC(10, 2), p_purchase_unit VARCHAR(20), p_units_in_base_unit NUMERIC(10, 2), p_min_size_to_order NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (
    SELECT 1
    FROM restaurant.suppliers
    WHERE id = p_supplier_id
    ) 
    THEN
    RAISE EXCEPTION 'Supplier with ID % does not exist', p_supplier_id;
    END IF;

    IF NOT EXISTS (
    SELECT 1
    FROM restaurant.ingredients
    WHERE id = p_ingredient_id
    ) 
    THEN
    RAISE EXCEPTION 'Ingredient with ID % does not exist', p_ingredient_id;
    END IF;

    IF EXISTS (
    SELECT 1
    FROM restaurant.suppliers_ingredients
    WHERE supplier_id = p_supplier_id
    AND ingredient_id = p_ingredient_id
    ) 
    THEN
    RAISE EXCEPTION 'This supplier already provides this ingredient';
    END IF;

    INSERT INTO restaurant.suppliers_ingredients (supplier_id, ingredient_id, price, purchase_unit, units_in_base_unit,min_size_to_order)
    VALUES (p_supplier_id, p_ingredient_id, p_price, p_purchase_unit, p_units_in_base_unit, p_min_size_to_order);
END;
$$;

-- Додавання інгредієнта постачальнику.
-- Виклик
-- CALL restaurant.sp_add_supplier_ingredient(1, 2, 20.00, 'box', 10.00, 1.00);





-- Додає нову страву до меню.

CREATE OR REPLACE PROCEDURE restaurant.sp_add_menu_item(p_category_id BIGINT, p_name VARCHAR(255), p_preparation_time INTEGER, p_price NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (
    SELECT 1
    FROM restaurant.categories
    WHERE id = p_category_id
    ) 
    THEN
    RAISE EXCEPTION 'Category with ID % does not exist', p_category_id;
    END IF;

    INSERT INTO restaurant.menu_items (category_id, preparation_time, price, name)
    VALUES (p_category_id, p_preparation_time, p_price, p_name);
END;
$$;

-- Додавання нової страви.
-- CALL restaurant.sp_add_menu_item(1, 'Chicken Pasta', 25, 220.00);


-- UPDATE PROCEDURES

-- Оновлює ціну страви.

CREATE OR REPLACE PROCEDURE restaurant.sp_update_menu_item_price(p_menu_item_id BIGINT, p_new_price NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_new_price < 0 THEN
    RAISE EXCEPTION 'Price cannot be negative';
    END IF;

    UPDATE restaurant.menu_items
    SET price = p_new_price
    WHERE id = p_menu_item_id;

    IF NOT FOUND THEN
    RAISE EXCEPTION 'Menu item with ID % does not exist', p_menu_item_id;
    END IF;
END;
$$;

-- Оновлення ціни страви.
-- SELECT id, name, price
-- FROM restaurant.menu_items
-- WHERE id = 1;

-- Виклик
-- CALL restaurant.sp_update_menu_item_price(1, 250.00);
--
-- SELECT id, name, price
-- FROM restaurant.menu_items
-- WHERE id = 1;






-- Змінює роль працівника.

CREATE OR REPLACE PROCEDURE restaurant.sp_change_employee_role(p_employee_id BIGINT, p_new_role_id BIGINT
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (
    SELECT 1
    FROM restaurant.roles
    WHERE id = p_new_role_id
    ) 
    THEN
    RAISE EXCEPTION 'Role with ID % does not exist', p_new_role_id;
    END IF;

    UPDATE restaurant.employees
    SET role_id = p_new_role_id
    WHERE id = p_employee_id;

    IF NOT FOUND THEN
    RAISE EXCEPTION 'Employee with ID % does not exist', p_employee_id;
    END IF;
END;
$$;


-- Зміна ролі працівника.
-- SELECT id, first_name, last_name, role_id
-- FROM restaurant.employees
-- WHERE id = 1;

-- Виклик

-- CALL restaurant.sp_change_employee_role(1, 2);
--
-- SELECT id, first_name, last_name, role_id
-- FROM restaurant.employees
-- WHERE id = 1;
