-- 1. Total Orders
SELECT COUNT("Order ID") AS total_orders
FROM supply_chain;

-- 2. Total Inventory Value
SELECT SUM("Inventory Value") AS total_inventory_value
FROM supply_chain;

-- 3. On-Time Delivery Percentage
SELECT 
    ROUND(
        COUNT(CASE WHEN "Delivery Status" = 'On Time' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS on_time_delivery_percentage
FROM supply_chain;

-- 4. Delayed Shipments by Supplier
SELECT 
    Supplier,
    COUNT(*) AS delayed_shipments
FROM supply_chain
WHERE "Delivery Status" = 'Delayed'
GROUP BY Supplier
ORDER BY delayed_shipments DESC;

-- 5. Shipping Cost by Region
SELECT 
    Region,
    SUM("Shipping Cost") AS total_shipping_cost
FROM supply_chain
GROUP BY Region
ORDER BY total_shipping_cost DESC;

-- 6. Products Below Reorder Level
SELECT 
    Product,
    "Stock Level",
    "Reorder Level"
FROM supply_chain
WHERE "Stock Level" <= "Reorder Level";

-- 7. Average Lead Time by Supplier
SELECT 
    Supplier,
    ROUND(AVG("Lead Time Days"), 2) AS avg_lead_time
FROM supply_chain
GROUP BY Supplier
ORDER BY avg_lead_time DESC;

-- 8. Warehouse Performance
SELECT 
    Warehouse,
    COUNT("Order ID") AS total_orders,
    COUNT(CASE WHEN "Delivery Status" = 'On Time' THEN 1 END) AS on_time_orders,
    COUNT(CASE WHEN "Delivery Status" = 'Delayed' THEN 1 END) AS delayed_orders
FROM supply_chain
GROUP BY Warehouse
ORDER BY on_time_orders DESC;