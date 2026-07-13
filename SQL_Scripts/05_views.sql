View 1 - Supplier Purchase Summary

CREATE OR REPLACE VIEW vw_supplier_purchase_summary AS
SELECT
    s.supplier_id,
    s.supplier_name,
    COUNT(po.po_id) AS total_purchase_orders,
    SUM(po.total_amount) AS total_purchase_amount
FROM suppliers s
JOIN purchase_orders po
ON s.supplier_id = po.supplier_id
GROUP BY
    s.supplier_id,
    s.supplier_name;
    
View 2 - Inventory Summary

CREATE OR REPLACE VIEW vw_inventory_summary AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    w.warehouse_name,
    i.quantity_on_hand
FROM inventory i
JOIN products p
ON i.product_id = p.product_id
JOIN warehouses w
ON i.warehouse_id = w.warehouse_id;