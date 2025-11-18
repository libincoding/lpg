-- Enhanced Inventory Management Tables
-- Run this to add inventory tracking and reservation features

-- 1. Inventory Logs Table - Track all inventory changes
CREATE TABLE IF NOT EXISTS `inventory_logs` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `cylinder_id` INT NOT NULL,
  `action_type` ENUM('order_placed', 'delivery_completed', 'manual_update', 'return_processed', 'damage_reported', 'restock') NOT NULL,
  `old_quantity` INT NOT NULL,
  `new_quantity` INT NOT NULL,
  `quantity_change` INT GENERATED ALWAYS AS (new_quantity - old_quantity) STORED,
  `changed_by` INT NOT NULL,
  `notes` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`cylinder_id`) REFERENCES `cylinder_inventory`(`id`) ON DELETE CASCADE,
  FOREIGN KEY (`changed_by`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  INDEX `idx_cylinder_logs` (`cylinder_id`, `created_at`),
  INDEX `idx_action_type` (`action_type`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Cylinder Reservations Table - Temporary reservations during checkout
CREATE TABLE IF NOT EXISTS `cylinder_reservations` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `customer_id` INT NOT NULL,
  `cylinder_type` VARCHAR(100) NOT NULL,
  `quantity` INT NOT NULL,
  `reserved_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `expires_at` TIMESTAMP NOT NULL,
  FOREIGN KEY (`customer_id`) REFERENCES `users`(`id`) ON DELETE CASCADE,
  UNIQUE KEY `unique_customer_cylinder` (`customer_id`, `cylinder_type`),
  INDEX `idx_expires` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Add min_stock_alert column to cylinder_inventory if not exists
ALTER TABLE `cylinder_inventory` 
ADD COLUMN IF NOT EXISTS `min_stock_alert` INT DEFAULT 10 AFTER `available_quantity`,
ADD COLUMN IF NOT EXISTS `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP AFTER `description`,
ADD COLUMN IF NOT EXISTS `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER `created_at`;

-- 4. Update existing inventory with default min_stock_alert values
UPDATE `cylinder_inventory` SET `min_stock_alert` = 10 WHERE `min_stock_alert` IS NULL;

-- 5. Create inventory summary view for quick analytics
CREATE OR REPLACE VIEW `inventory_summary` AS
SELECT 
    ci.id,
    ci.cylinder_type,
    ci.unit_price,
    ci.total_quantity,
    ci.available_quantity,
    ci.min_stock_alert,
    ci.status,
    CASE 
        WHEN ci.available_quantity <= ci.min_stock_alert THEN 'low'
        WHEN ci.available_quantity <= (ci.total_quantity * 0.3) THEN 'medium'
        ELSE 'good'
    END as stock_level,
    ROUND((ci.available_quantity / ci.total_quantity) * 100, 1) as availability_percent,
    COUNT(o.id) as total_orders,
    COALESCE(SUM(o.quantity), 0) as total_sold,
    COALESCE(SUM(CASE WHEN o.created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN o.quantity ELSE 0 END), 0) as sold_last_30_days,
    ci.updated_at
FROM cylinder_inventory ci
LEFT JOIN orders o ON ci.cylinder_type = o.cylinder_type AND o.status != 'cancelled'
GROUP BY ci.id, ci.cylinder_type, ci.unit_price, ci.total_quantity, ci.available_quantity, ci.min_stock_alert, ci.status, ci.updated_at;

-- 6. Create cleanup event for expired reservations
DELIMITER $$
CREATE EVENT IF NOT EXISTS `cleanup_expired_reservations`
ON SCHEDULE EVERY 1 MINUTE
DO
BEGIN
    DELETE FROM cylinder_reservations WHERE expires_at < NOW();
END$$
DELIMITER ;

-- Enable event scheduler if not already enabled
SET GLOBAL event_scheduler = ON;

-- 7. Insert sample inventory logs for existing data
INSERT IGNORE INTO `inventory_logs` (`cylinder_id`, `action_type`, `old_quantity`, `new_quantity`, `changed_by`, `notes`)
SELECT 
    id as cylinder_id,
    'manual_update' as action_type,
    0 as old_quantity,
    available_quantity as new_quantity,
    1 as changed_by,  -- Admin user ID
    'Initial inventory setup' as notes
FROM `cylinder_inventory`
WHERE id NOT IN (SELECT DISTINCT cylinder_id FROM inventory_logs);

-- 8. Create index for better performance on orders
CREATE INDEX IF NOT EXISTS `idx_orders_cylinder_status` ON `orders`(`cylinder_type`, `status`, `created_at`);
CREATE INDEX IF NOT EXISTS `idx_orders_created_at` ON `orders`(`created_at`);

-- 9. Update cylinder_inventory with better descriptions if empty
UPDATE `cylinder_inventory` SET 
    `description` = CASE 
        WHEN `cylinder_type` LIKE '%Domestic%' THEN 'Premium domestic LPG cylinder for household cooking and heating needs'
        WHEN `cylinder_type` LIKE '%Commercial%' THEN 'High-capacity commercial grade LPG cylinder for business and restaurant use'
        WHEN `cylinder_type` LIKE '%Portable%' THEN 'Lightweight portable LPG cylinder perfect for camping, outdoor cooking, and small appliances'
        WHEN `cylinder_type` LIKE '%Industrial%' THEN 'Heavy-duty industrial grade LPG cylinder for manufacturing and large-scale operations'
        ELSE 'Premium quality LPG cylinder with safety certifications and reliable performance'
    END
WHERE `description` IS NULL OR `description` = '';

-- 10. Create trigger to log inventory changes automatically
DELIMITER $$
CREATE TRIGGER IF NOT EXISTS `log_inventory_changes`
AFTER UPDATE ON `cylinder_inventory`
FOR EACH ROW
BEGIN
    IF OLD.available_quantity != NEW.available_quantity THEN
        INSERT INTO `inventory_logs` (`cylinder_id`, `action_type`, `old_quantity`, `new_quantity`, `changed_by`, `notes`)
        VALUES (NEW.id, 'manual_update', OLD.available_quantity, NEW.available_quantity, 1, 'Auto-logged inventory change');
    END IF;
END$$
DELIMITER ;

-- Success message
SELECT 'Inventory management system enhanced successfully!' as message,
       'Added inventory logs, reservations, and automated tracking' as details;