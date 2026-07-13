PACKAGE SPECIFICATION

CREATE OR REPLACE PACKAGE pkg_procurement AS

    PROCEDURE add_supplier
    (
        p_supplier_name   IN VARCHAR2,
        p_contact_person  IN VARCHAR2,
        p_phone_number    IN VARCHAR2,
        p_email           IN VARCHAR2,
        p_city            IN VARCHAR2,
        p_state           IN VARCHAR2,
        p_country         IN VARCHAR2
    );

    PROCEDURE update_product_price
    (
        p_product_id IN NUMBER,
        p_new_price  IN NUMBER
    );

    PROCEDURE update_inventory_stock
    (
        p_product_id IN NUMBER,
        p_quantity   IN NUMBER
    );

    FUNCTION get_supplier_total_purchase
    (
        p_supplier_id IN NUMBER
    ) RETURN NUMBER;

    FUNCTION get_product_stock
    (
        p_product_id IN NUMBER
    ) RETURN NUMBER;

END pkg_procurement;
/

PACKAGE BODY

CREATE OR REPLACE PACKAGE BODY pkg_procurement AS

--------------------------------------------------------
-- ADD SUPPLIER
--------------------------------------------------------

PROCEDURE add_supplier
(
    p_supplier_name   IN VARCHAR2,
    p_contact_person  IN VARCHAR2,
    p_phone_number    IN VARCHAR2,
    p_email           IN VARCHAR2,
    p_city            IN VARCHAR2,
    p_state           IN VARCHAR2,
    p_country         IN VARCHAR2
)
IS
BEGIN

    INSERT INTO suppliers
    (
        supplier_id,
        supplier_name,
        contact_person,
        phone_number,
        email,
        city,
        state,
        country,
        created_date
    )
    VALUES
    (
        seq_supplier.NEXTVAL,
        p_supplier_name,
        p_contact_person,
        p_phone_number,
        p_email,
        p_city,
        p_state,
        p_country,
        SYSDATE
    );

    COMMIT;

EXCEPTION

    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20001,'Supplier already exists.');

    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20002,SQLERRM);

END add_supplier;

--------------------------------------------------------
-- UPDATE PRODUCT PRICE
--------------------------------------------------------

PROCEDURE update_product_price
(
    p_product_id IN NUMBER,
    p_new_price  IN NUMBER
)
IS
BEGIN

    UPDATE products
    SET unit_price = p_new_price
    WHERE product_id = p_product_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20003,'Product not found.');
    END IF;

    COMMIT;

EXCEPTION

    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20004,SQLERRM);

END update_product_price;

--------------------------------------------------------
-- UPDATE INVENTORY
--------------------------------------------------------

PROCEDURE update_inventory_stock
(
    p_product_id IN NUMBER,
    p_quantity   IN NUMBER
)
IS
BEGIN

    UPDATE inventory
    SET quantity_on_hand = quantity_on_hand + p_quantity
    WHERE product_id = p_product_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20005,'Inventory record not found.');
    END IF;

    COMMIT;

EXCEPTION

    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20006,SQLERRM);

END update_inventory_stock;

--------------------------------------------------------
-- GET SUPPLIER PURCHASE
--------------------------------------------------------

FUNCTION get_supplier_total_purchase
(
    p_supplier_id NUMBER
)
RETURN NUMBER

IS

    v_total NUMBER;

BEGIN

    SELECT NVL(SUM(total_amount),0)
    INTO v_total
    FROM purchase_orders
    WHERE supplier_id = p_supplier_id;

    RETURN v_total;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 0;

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20007,SQLERRM);

END get_supplier_total_purchase;

--------------------------------------------------------
-- GET PRODUCT STOCK
--------------------------------------------------------

FUNCTION get_product_stock
(
    p_product_id NUMBER
)
RETURN NUMBER

IS

    v_stock NUMBER;

BEGIN

    SELECT NVL(SUM(quantity_on_hand),0)
    INTO v_stock
    FROM inventory
    WHERE product_id = p_product_id;

    RETURN v_stock;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        RETURN 0;

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20008,SQLERRM);

END get_product_stock;

END pkg_procurement;
/

BEGIN
    pkg_procurement.add_supplier(
        'Delta Electronics',
        'Anil Kumar',
        '9876543211',
        'anil@delta.com',
        'Hyderabad',
        'Telangana',
        'India'
    );
END;
/

BEGIN
    pkg_procurement.update_product_price(2001,6500);
END;
/

BEGIN
    pkg_procurement.update_inventory_stock(2001,50);
END;
/