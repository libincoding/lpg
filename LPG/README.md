# LPG Management System

A comprehensive web-based LPG (Liquefied Petroleum Gas) cylinder booking and management system.

## 🚀 Overview

The LPG Management System is a full-featured web application that manages the entire lifecycle of LPG cylinder orders, from customer booking to delivery tracking. It includes separate portals for customers, administrators, and delivery personnel.

## ✨ Features

### Customer Portal
- User registration and authentication
- Browse and order LPG cylinders
- Real-time order tracking
- View order history
- Receive notifications for order updates
- Cancel orders (before assignment)

### Admin Portal
- Dashboard with analytics
- Order management (view, assign, update status)
- User management
- Cylinder inventory management
- Payment verification
- Delivery staff management
- System settings and maintenance mode
- Real-time notifications

### Delivery Portal
- View assigned deliveries
- Update delivery status
- Mark orders as completed
- Track delivery history

## 📁 Project Structure

```
LPG/
├── index.php                  # Entry point (redirects to Home.html)
├── Home.html                  # Landing page
├── database_setup.sql         # Database schema
│
├── customer-portal.php        # Customer dashboard
├── customer-auth.php          # Customer login/register
├── customer-register.php      # Registration page
│
├── admin-portal.php           # Admin dashboard
├── manage-users.php           # User management
├── system-settings.php        # System configuration
├── system-status.php          # System health monitoring
├── cancelled-orders.php       # View cancelled orders
├── completed-orders.php       # View completed orders
│
├── delivery-portal.php        # Delivery staff dashboard
├── delivery-login.php         # Delivery staff login
├── delivery-operations.php    # Admin delivery management
├── delivery-tracking.php      # Track deliveries
├── pending-deliveries.php     # View pending deliveries
├── completed-deliveries.php   # View completed deliveries
│
├── config/
│   └── database.php           # Database configuration
│
├── includes/
│   ├── auth.php               # Authentication system
│   ├── orders.php             # Order management
│   ├── admin.php              # Admin functions
│   ├── notification_helper.php # Notification system
│   └── utils.php              # Utility functions
│
├── api/
│   ├── notifications.php      # Notification API
│   ├── sse-notifications.php  # Server-Sent Events for real-time updates
│   ├── inventory.php          # Inventory API
│   ├── order-status.php       # Order status API
│   └── analytics.php          # Analytics API
│
├── admin/
│   ├── cylinder-inventory.php # Inventory management
│   ├── payment-verification.php # Payment verification
│   └── restock_cylinders.php  # Restocking interface
│
├── css/                       # Stylesheets
├── js/                        # JavaScript files
├── images/                    # Image assets
├── uploads/                   # User uploaded files
├── logs/                      # System logs
├── backups/                   # Database backups
└── exports/                   # Data exports
```

## 🛠️ Technology Stack

- **Backend:** PHP 8.3.14
- **Database:** MySQL 9.1.0
- **Frontend:** HTML5, CSS3, JavaScript
- **Server:** Apache (WAMP)
- **Real-time:** Server-Sent Events (SSE)

## 📦 Database Schema

The system uses the following main tables:
- `users` - Customer, admin, and delivery staff accounts
- `cylinder_inventory` - LPG cylinder stock management
- `orders` - Customer orders and tracking
- `order_assignments` - Delivery staff assignments
- `notifications` - User notifications
- `system_settings` - Configuration settings
- `maintenance_mode` - System maintenance control

## 🚀 Installation

1. **Setup WAMP Server**
   - Install WAMP64
   - Ensure PHP 8.3+ and MySQL 9.1+ are running

2. **Clone/Copy Project**
   ```bash
   Copy files to: c:\wamp64\www\LPG\
   ```

3. **Database Setup**
   - Open phpMyAdmin (http://localhost/phpmyadmin)
   - Import `database_setup.sql`
   - This creates `liaa_lpg_system` database with all tables

4. **Configure Database**
   - Edit `config/database.php`
   - Set your MySQL credentials

5. **Set Permissions**
   - Ensure `uploads/`, `logs/`, `exports/` folders are writable

6. **Access Application**
   - Customer Portal: `http://localhost/LPG/customer-auth.php`
   - Admin Portal: `http://localhost/LPG/admin-portal.php`
   - Delivery Portal: `http://localhost/LPG/delivery-login.php`

## 👤 Default Admin Account

After running `database_setup.sql`, use these credentials:
- **Email:** admin@liaa.com
- **Password:** admin123

**⚠️ Change the default password immediately after first login!**

## 🔧 Configuration

### Maintenance Mode
- Enable/disable via Admin Portal → System Settings
- Blocks customer access while allowing admin operations
- Display custom maintenance message

### System Settings
- Configure via `system-settings.php`
- Adjust order limits, pricing, notifications, etc.

## 📊 Key Functionality

### Order Workflow
1. Customer places order
2. Admin reviews and assigns to delivery staff
3. Delivery staff receives assignment
4. Delivery staff updates status (picked up → in transit → delivered)
5. Customer receives real-time notifications

### Inventory Management
- Track cylinder stock levels
- Automatic quantity updates on orders
- Low stock alerts
- Restocking interface

### Notifications
- Real-time updates using SSE
- Order status changes
- Assignment notifications
- System announcements

## 🔒 Security Features

- Password hashing (bcrypt)
- Session management
- SQL injection prevention (prepared statements)
- Role-based access control
- Input validation and sanitization
- CSRF protection

## 📝 Additional Files

- `about.html` - About page
- `contact.html` - Contact information
- `privacypolicy.html` - Privacy policy
- `termsofservice.html` - Terms of service
- `maintenance.html` - Maintenance mode page
- `MAINTENANCE_MODE_GUIDE.md` - Maintenance mode documentation

## 🐛 Development Files (Can be removed in production)

- `test*.php` - Test scripts
- `debug*.php` - Debugging utilities
- `fix*.php` - One-time fix scripts
- `setup*.php` - Setup scripts
- `*-demo.html` - Demo/mockup files

## 📄 License

This project is for educational/commercial use by LIAA organization.

## 👥 Support

For issues or questions, refer to the contact page or system administrator.

---

**Version:** 1.0  
**Last Updated:** November 2025  
**Developed by:** LIAA Development Team
