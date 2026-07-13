INSERT INTO suppliers VALUES
(1001,'Tata Steel','Rajesh Kumar','9876543210','rajesh@tatasteel.com','Jamshedpur','Jharkhand','India',SYSDATE);

INSERT INTO suppliers VALUES
(1002,'JSW Steel','Amit Sharma','9876543211','amit@jsw.in','Vijayanagar','Karnataka','India',SYSDATE);

INSERT INTO suppliers VALUES
(1003,'Jindal Steel','Ravi Verma','9876543212','ravi@jindal.com','Raigarh','Chhattisgarh','India',SYSDATE);

INSERT INTO suppliers VALUES
(1004,'Hindalco','Suresh Rao','9876543213','suresh@hindalco.com','Renukoot','Uttar Pradesh','India',SYSDATE);

INSERT INTO suppliers VALUES
(1005,'Vedanta','Mahesh Gupta','9876543214','mahesh@vedanta.com','Goa','Goa','India',SYSDATE);

INSERT INTO suppliers VALUES
(1006,'ABB India','Vikas Singh','9876543215','vikas@abb.com','Bengaluru','Karnataka','India',SYSDATE);

INSERT INTO suppliers VALUES
(1007,'Siemens India','Kiran Patel','9876543216','kiran@siemens.com','Mumbai','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1008,'Schneider Electric','Ajay Nair','9876543217','ajay@se.com','Hyderabad','Telangana','India',SYSDATE);

INSERT INTO suppliers VALUES
(1009,'L and T Electrical','Deepak Reddy','9876543218','deepak@lnt.com','Chennai','Tamil Nadu','India',SYSDATE);

INSERT INTO suppliers VALUES
(1010,'Havells India','Manoj Jain','9876543219','manoj@havells.com','Noida','Uttar Pradesh','India',SYSDATE);

INSERT INTO suppliers VALUES
(1011,'Crompton','Prakash Rao','9876543220','prakash@crompton.com','Mumbai','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1012,'Polycab','Nitin Shah','9876543221','nitin@polycab.com','Mumbai','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1013,'Finolex','Sanjay Kulkarni','9876543222','sanjay@finolex.com','Pune','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1014,'KEI Industries','Anil Mehta','9876543223','anil@kei.com','Delhi','Delhi','India',SYSDATE);

INSERT INTO suppliers VALUES
(1015,'Anchor Electricals','Rohit Bansal','9876543224','rohit@anchor.com','Mumbai','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1016,'Legrand India','Arun Menon','9876543225','arun@legrand.com','Mumbai','Maharashtra','India',SYSDATE);

INSERT INTO suppliers VALUES
(1017,'Bharat Electronics','Ramesh Iyer','9876543226','ramesh@bel.co.in','Bengaluru','Karnataka','India',SYSDATE);

INSERT INTO suppliers VALUES
(1018,'BHEL','Venkatesh Rao','9876543227','venkat@bhel.in','Hyderabad','Telangana','India',SYSDATE);

INSERT INTO suppliers VALUES
(1019,'Kirloskar Electric','Harish Gowda','9876543228','harish@kirloskar.com','Bengaluru','Karnataka','India',SYSDATE);

INSERT INTO suppliers VALUES
(1020,'CG Power','Sathish Kumar','9876543229','sathish@cgpower.com','Mumbai','Maharashtra','India',SYSDATE);

COMMIT;


UPDATE products
SET unit_of_measure =
CASE
    WHEN product_name LIKE 'Steel Rod%' THEN 'Ton'
    WHEN product_name LIKE 'Steel Sheet%' THEN 'Ton'
    WHEN product_name LIKE 'Copper Cable%' THEN 'Meter'
    WHEN product_name LIKE 'Aluminium Sheet%' THEN 'Sheet'
    WHEN product_name LIKE 'GI Pipe%' THEN 'Meter'
    WHEN product_name LIKE 'Ball Valve%' THEN 'Nos'
    WHEN product_name LIKE 'Bearing%' THEN 'Nos'
    WHEN product_name LIKE 'AC Motor%' THEN 'Nos'
    WHEN product_name LIKE 'DC Motor%' THEN 'Nos'
    WHEN product_name LIKE 'PLC Module%' THEN 'Nos'
    WHEN product_name LIKE 'Relay%' THEN 'Nos'
    WHEN product_name LIKE 'Contactor%' THEN 'Nos'
    WHEN product_name LIKE 'MCC Panel%' THEN 'Nos'
    WHEN product_name LIKE 'Sensor%' THEN 'Nos'
    WHEN product_name LIKE 'Pressure Gauge%' THEN 'Nos'
    WHEN product_name LIKE 'Conveyor Belt%' THEN 'Meter'
    WHEN product_name LIKE 'Welding Electrode%' THEN 'Box'
    WHEN product_name LIKE 'Nut Bolt Set%' THEN 'Pack'
    WHEN product_name LIKE 'Transformer%' THEN 'Nos'
    WHEN product_name LIKE 'Circuit Breaker%' THEN 'Nos'
END;
COMMIT;

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3001,'Hyderabad Warehouse','Hyderabad','Telangana','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3002,'Visakhapatnam Warehouse','Visakhapatnam','Andhra Pradesh','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3003,'Bengaluru Warehouse','Bengaluru','Karnataka','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3004,'Chennai Warehouse','Chennai','Tamil Nadu','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3005,'Mumbai Warehouse','Mumbai','Maharashtra','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3006,'Pune Warehouse','Pune','Maharashtra','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3007,'Kolkata Warehouse','Kolkata','West Bengal','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3008,'Ahmedabad Warehouse','Ahmedabad','Gujarat','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3009,'Delhi Warehouse','New Delhi','Delhi','India');

INSERT INTO warehouses
(warehouse_id, warehouse_name, city, state, country)
VALUES
(3010,'Coimbatore Warehouse','Coimbatore','Tamil Nadu','India');

COMMIT;

BEGIN
    FOR i IN 1..100 LOOP

        INSERT INTO purchase_orders
        (
            po_id,
            supplier_id,
            po_date,
            status,
            total_amount
        )
        VALUES
        (
            seq_po.NEXTVAL,
            1001 + MOD(i-1,20),
            TRUNC(SYSDATE) - MOD(i,90),

            CASE MOD(i,4)
                WHEN 0 THEN 'APPROVED'
                WHEN 1 THEN 'PENDING'
                WHEN 2 THEN 'CLOSED'
                ELSE 'CANCELLED'
            END,

            ROUND(DBMS_RANDOM.VALUE(10000,500000),2)
        );

    END LOOP;

    COMMIT;
END;
/

BEGIN
    FOR i IN 1..500 LOOP

        INSERT INTO purchase_order_lines
        (
            po_line_id,
            po_id,
            product_id,
            quantity,
            unit_price,
            line_amount
        )
        VALUES
        (
            seq_po_line.NEXTVAL,
            4001 + MOD(i-1,100),
            2001 + MOD(i-1,100),
            TRUNC(DBMS_RANDOM.VALUE(5,50)),
            ROUND(DBMS_RANDOM.VALUE(100,5000),2),
            ROUND(
                TRUNC(DBMS_RANDOM.VALUE(5,50)) *
                DBMS_RANDOM.VALUE(100,5000),
            2)
        );

    END LOOP;

    COMMIT;
END;
/

BEGIN
    FOR i IN 1..100 LOOP

        INSERT INTO inventory
        (
            inventory_id,
            product_id,
            warehouse_id,
            quantity_on_hand
        )
        VALUES
        (
            seq_inventory.NEXTVAL,
            2001 + MOD(i-1,100),
            3001 + MOD(i-1,10),
            TRUNC(DBMS_RANDOM.VALUE(50,1000))
        );

    END LOOP;

    COMMIT;
END;
/