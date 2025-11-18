-- LIAA LPG System Backup
-- Generated on: 2025-09-10 12:31:57

-- Table: users
TRUNCATE TABLE users;
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('1', 'Admin', 'admin@lia.com', '+91-481-123-9999', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'Logos Junction, Kottayam, Kerala', 'active', '2025-09-04 21:34:59', '2025-09-10 17:45:27');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('2', 'John Doe', 'john@example.com', '+91-9876543210', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'customer', '123 Main Street, Kottayam, Kerala', 'active', '2025-09-04 21:35:01', '2025-09-09 20:20:58');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('3', 'Bob Wilson', 'bob@liaalpg.com', '+91-9876543211', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'delivery', 'Delivery Center, Kottayam, Kerala', 'active', '2025-09-04 21:35:02', '2025-09-09 21:45:26');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('4', 'libin', 'libin@gmail.com', '999999999', '$2y$10$zPVrgtniIenyveY3znAG4OCEfO2YusvAEAgx0QQJKUE2u59DCcBhi', 'delivery', 'mariyapalli', 'active', '2025-09-05 22:11:20', '2025-09-09 21:51:20');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('5', 'abhimanyu', 'abhi@gmail.com', '99999999999', '$2y$10$lf4s.bZ.SJa/B6RX3LGQYuwSai5veRe1AzZyr4NiMHy.AfmnInMdq', 'customer', 'mariyapalli', 'active', '2025-09-07 00:14:24', '2025-09-09 21:30:30');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('6', 'george', 'george@gmail.com', '5454444444', '$2y$10$ZrkEoalkEKN3NlWntenXj.HHlpugQo8rHRAvvuW.EzozHnDXzNF7e', 'customer', 'mariyapalli', 'active', '2025-09-08 23:20:33', '2025-09-09 15:45:32');
INSERT INTO users (id, name, email, phone, password, role, address, status, created_at, updated_at) VALUES ('7', 'John Doe', 'john.doe@example.com', '+1234567890', '$2y$10$oQ9xOWtyls/u4BtdpcxTQud2Aoq3rgBqwV6iCZlUVffx2W.xBr2T2', 'customer', '123 Test Street, Test City, Test State', 'active', '2025-09-09 14:50:34', '2025-09-09 14:50:34');

-- Table: orders
TRUNCATE TABLE orders;
INSERT INTO orders (id, customer_id, delivery_person_id, cylinder_type, quantity, delivery_address, delivery_date, delivery_time, contact_number, special_instructions, total_amount, payment_status, status, created_at, updated_at, delivered_at, delivery_notes) VALUES ('10', '5', '4', 'Large (19kg)', '1', 'mariyapalli', '2025-09-12', '16:00:00', '99999999999', 'no', '1250.00', 'pending', 'processing', '2025-09-09 15:20:47', '2025-09-09 15:21:20', NULL, NULL);
INSERT INTO orders (id, customer_id, delivery_person_id, cylinder_type, quantity, delivery_address, delivery_date, delivery_time, contact_number, special_instructions, total_amount, payment_status, status, created_at, updated_at, delivered_at, delivery_notes) VALUES ('11', '6', '3', 'Standard (14.2kg)', '1', 'mariyapalli', '2025-09-19', '12:00:00', '5454444444', 'y', '900.00', 'pending', 'out_for_delivery', '2025-09-09 15:45:47', '2025-09-09 21:48:53', NULL, '');
INSERT INTO orders (id, customer_id, delivery_person_id, cylinder_type, quantity, delivery_address, delivery_date, delivery_time, contact_number, special_instructions, total_amount, payment_status, status, created_at, updated_at, delivered_at, delivery_notes) VALUES ('12', '2', '4', 'Mini (2kg)', '1', '123 Main Street, Kottayam, Kerala', '2025-09-22', '12:00:00', '+91-9876543210', 'cx', '370.00', 'pending', 'processing', '2025-09-09 20:21:14', '2025-09-09 20:23:35', NULL, NULL);
INSERT INTO orders (id, customer_id, delivery_person_id, cylinder_type, quantity, delivery_address, delivery_date, delivery_time, contact_number, special_instructions, total_amount, payment_status, status, created_at, updated_at, delivered_at, delivery_notes) VALUES ('13', '2', '4', 'Small (5kg)', '1', '123 Main Street, Kottayam, Kerala', '2025-09-17', '16:00:00', '+91-9876543210', '', '630.00', 'pending', 'processing', '2025-09-09 20:21:26', '2025-09-09 20:30:10', NULL, NULL);

-- Table: system_settings
TRUNCATE TABLE system_settings;
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('1', 'maintenance_mode', '0', '1', '2025-09-09 15:51:51');
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('2', 'email_notifications', '1', '1', '2025-09-09 15:51:51');
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('3', 'sms_notifications', '1', '1', '2025-09-09 15:51:51');
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('4', 'order_notifications', '1', '1', '2025-09-09 15:51:51');
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('5', 'delivery_notifications', '1', '1', '2025-09-09 15:51:51');
INSERT INTO system_settings (id, setting_name, setting_value, updated_by, updated_at) VALUES ('6', 'company_logo', 'uploads/logo_1757507461_68c16f85dc315.jpg', '1', '2025-09-10 18:01:01');

