Total Suppliers

SELECT COUNT(*) AS total_suppliers
FROM suppliers;

Total Products

SELECT COUNT(*) AS total_products
FROM products;

Total Purchase Orders

SELECT COUNT(*) AS total_purchase_orders
FROM purchase_orders;

Supplier-wise Purchase Summary

SELECT
    s.supplier_name,
    COUNT(po.po_id) AS total_orders,
    SUM(po.total_amount) AS total_purchase_amount
FROM suppliers s
JOIN purchase_orders po
ON s.supplier_id = po.supplier_id
GROUP BY s.supplier_name
ORDER BY total_purchase_amount DESC;

Top 10 Costliest Purchase Orders

SELECT
    po_id,
    supplier_id,
    total_amount
FROM purchase_orders
ORDER BY total_amount DESC
FETCH FIRST 10 ROWS ONLY;

Approved Purchase Orders

SELECT *
FROM purchase_orders
WHERE status='APPROVED'
ORDER BY total_amount DESC;

Pending Purchase Orders

SELECT *
FROM purchase_orders
WHERE status='PENDING'
ORDER BY po_date DESC;

Warehouse-wise Stock

SELECT
    w.warehouse_name,
    SUM(i.quantity_on_hand) AS total_stock
FROM warehouses w
JOIN inventory i
ON w.warehouse_id=i.warehouse_id
GROUP BY w.warehouse_name
ORDER BY total_stock DESC;

Product-wise Inventory

SELECT
    p.product_name,
    i.quantity_on_hand,
    w.warehouse_name
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
JOIN warehouses w
ON i.warehouse_id=w.warehouse_id
ORDER BY i.quantity_on_hand DESC;

Low Stock Products

SELECT
    p.product_name,
    i.quantity_on_hand
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
WHERE i.quantity_on_hand < 100
ORDER BY i.quantity_on_hand;

Category-wise Product Count

SELECT
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC;

Average Purchase Order Value

SELECT
    ROUND(AVG(total_amount),2) AS average_purchase_amount
FROM purchase_orders;

Top 5 Products by Stock

SELECT
    p.product_name,
    i.quantity_on_hand
FROM inventory i
JOIN products p
ON i.product_id=p.product_id
ORDER BY i.quantity_on_hand DESC
FETCH FIRST 5 ROWS ONLY;

Supplier-wise Approved Orders

SELECT
    s.supplier_name,
    COUNT(*) AS approved_orders
FROM suppliers s
JOIN purchase_orders po
ON s.supplier_id=po.supplier_id
WHERE po.status='APPROVED'
GROUP BY s.supplier_name
ORDER BY approved_orders DESC;

Monthly Purchase Summary

SELECT
    TO_CHAR(po_date,'MON-YYYY') AS purchase_month,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_amount
FROM purchase_orders
GROUP BY TO_CHAR(po_date,'MON-YYYY')
ORDER BY MIN(po_date);