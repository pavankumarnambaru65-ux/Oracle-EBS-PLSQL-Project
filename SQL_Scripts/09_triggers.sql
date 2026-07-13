CREATE OR REPLACE TRIGGER trg_update_inventory
AFTER INSERT ON purchase_order_lines
FOR EACH ROW

BEGIN

    UPDATE inventory
    SET quantity_on_hand = quantity_on_hand + :NEW.quantity
    WHERE product_id = :NEW.product_id
      AND warehouse_id = 3001;

END;
/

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
    4001,
    2001,
    10,
    500,
    5000
);

COMMIT;