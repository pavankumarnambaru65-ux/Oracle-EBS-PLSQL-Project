Procedure 1 - Add New Supplier

CREATE OR REPLACE PROCEDURE add_supplier (
    p_supplier_name   IN VARCHAR2,
    p_contact_person  IN VARCHAR2,
    p_phone_number    IN VARCHAR2,
    p_email           IN VARCHAR2,
    p_city            IN VARCHAR2,
    p_state           IN VARCHAR2,
    p_country         IN VARCHAR2
)
AS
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
END;
/

DECLARE
    v_dummy NUMBER;
BEGIN
    LOOP
        v_dummy := seq_supplier.NEXTVAL;
        EXIT WHEN v_dummy >= 1021;
    END LOOP;
END;
/

BEGIN
    add_supplier(
        'Bosch India',
        'Rohit Sharma',
        '9876549999',
        'rohit@bosch.com',
        'Bengaluru',
        'Karnataka',
        'India'
    );
END;
/

Procedure 2 - Update Product Price

CREATE OR REPLACE PROCEDURE update_product_price (
    p_product_id IN NUMBER,
    p_new_price  IN NUMBER
)
AS
BEGIN
    UPDATE products
    SET unit_price = p_new_price
    WHERE product_id = p_product_id;

    COMMIT;
END;
/

BEGIN
    update_product_price(2001,7500);
END;
/