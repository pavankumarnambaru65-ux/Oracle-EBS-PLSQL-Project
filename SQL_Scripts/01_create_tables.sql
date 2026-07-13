CREATE TABLE suppliers (
    supplier_id NUMBER PRIMARY KEY,
    supplier_name VARCHAR2(100) NOT NULL,
    contact_person VARCHAR2(100),
    phone_number VARCHAR2(15),
    email VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50),
    created_date DATE DEFAULT SYSDATE
);


CREATE TABLE warehouses (
    warehouse_id NUMBER PRIMARY KEY,
    warehouse_name VARCHAR2(100) NOT NULL,
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50)
);

CREATE TABLE purchase_orders (
    po_id NUMBER PRIMARY KEY,
    supplier_id NUMBER,
    po_date DATE,
    status VARCHAR2(30),
    total_amount NUMBER(12,2),
    CONSTRAINT fk_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
);

CREATE TABLE purchase_order_lines (
    po_line_id NUMBER PRIMARY KEY,
    po_id NUMBER,
    product_id NUMBER,
    quantity NUMBER,
    unit_price NUMBER(10,2),
    line_amount NUMBER(12,2),

    CREATE TABLE inventory (
    inventory_id NUMBER PRIMARY KEY,
    product_id NUMBER,
    warehouse_id NUMBER,
    quantity_on_hand NUMBER,