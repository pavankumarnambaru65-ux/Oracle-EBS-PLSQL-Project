Create Indexes

CREATE INDEX idx_supplier_name
ON suppliers(supplier_name);

CREATE INDEX idx_product_category
ON products(category);

CREATE INDEX idx_po_supplier
ON purchase_orders(supplier_id);

CREATE INDEX idx_inventory_product
ON inventory(product_id);