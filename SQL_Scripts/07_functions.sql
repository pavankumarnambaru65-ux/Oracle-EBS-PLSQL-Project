Function - Get Supplier Total Purchase

CREATE OR REPLACE FUNCTION get_supplier_total_purchase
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
END;
/

Package Specification

CREATE OR REPLACE PACKAGE pkg_procurement AS

    PROCEDURE add_new_supplier
    (
        p_supplier_name   IN VARCHAR2,
        p_contact_person  IN VARCHAR2,
        p_phone_number    IN VARCHAR2,
        p_email           IN VARCHAR2,
        p_city            IN VARCHAR2,
        p_state           IN VARCHAR2,
        p_country         IN VARCHAR2
    );

    FUNCTION get_total_purchase
    (
        p_supplier_id IN NUMBER
    ) RETURN NUMBER;

END pkg_procurement;
/