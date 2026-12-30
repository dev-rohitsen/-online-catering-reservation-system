-- Cloudflare D1 (SQLite) Schema and Seed Data
-- Converted from database/catering_db.sql

CREATE TABLE IF NOT EXISTS `cart` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `client_id` INTEGER NOT NULL,
  `inventory_id` INTEGER NOT NULL,
  `price` REAL NOT NULL,
  `quantity` INTEGER NOT NULL,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `categories` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `category` TEXT NOT NULL,
  `description` TEXT DEFAULT NULL,
  `status` INTEGER NOT NULL DEFAULT 1,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO `categories` (`id`, `category`, `description`, `status`, `date_created`) VALUES
(1, 'Meats', '&lt;p style=&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;&quot;&gt;Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed sed ex efficitur, sodales odio ac, fermentum purus. Vestibulum pretium mi dolor, varius bibendum nulla condimentum non. Aenean faucibus non leo in aliquet. Vestibulum luctus quis leo at pharetra. Donec a sapien sed est condimentum pulvinar. Vivamus ultrices fringilla massa nec varius. Aenean et convallis tellus. Donec semper dolor quis tellus scelerisque dictum. Cras posuere augue in turpis aliquet, sed mattis ante faucibus.&lt;/p&gt;&lt;p style=&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;&quot;&gt;Pellentesque dapibus felis nulla, id vehicula ligula bibendum sed. Vestibulum in quam sed magna auctor iaculis. Vestibulum fermentum rutrum volutpat. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut in sollicitudin mi. Sed elit lorem, ultricies in hendrerit a, gravida et lorem. Donec sollicitudin ultrices diam et pellentesque. Integer tortor orci, commodo in felis id, rhoncus viverra mi. Fusce risus ligula, ullamcorper vitae ligula id, dictum ornare risus. Mauris bibendum blandit elementum. Etiam nec orci lacinia ligula pulvinar sagittis nec sed felis. Duis pharetra lacinia mattis. Etiam euismod ante quis ultricies porta. Fusce nec felis et neque lobortis vulputate.&lt;/p&gt;', 1, '2021-08-04 11:37:48'),
(2, 'Veges', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Pellentesque dapibus felis nulla, id vehicula ligula bibendum sed. Vestibulum in quam sed magna auctor iaculis. Vestibulum fermentum rutrum volutpat. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut in sollicitudin mi. Sed elit lorem, ultricies in hendrerit a, gravida et lorem. Donec sollicitudin ultrices diam et pellentesque. Integer tortor orci, commodo in felis id, rhoncus viverra mi. Fusce risus ligula, ullamcorper vitae ligula id, dictum ornare risus. Mauris bibendum blandit elementum. Etiam nec orci lacinia ligula pulvinar sagittis nec sed felis. Duis pharetra lacinia mattis. Etiam euismod ante quis ultricies porta. Fusce nec felis et neque lobortis vulputate.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 11:38:12'),
(3, 'Sandwiches', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 11:38:44'),
(4, 'Chicken', '&lt;p style=&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;&quot;&gt;Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed sed ex efficitur, sodales odio ac, fermentum purus. Vestibulum pretium mi dolor, varius bibendum nulla condimentum non. Aenean faucibus non leo in aliquet. Vestibulum luctus quis leo at pharetra. Donec a sapien sed est condimentum pulvinar. Vivamus ultrices fringilla massa nec varius. Aenean et convallis tellus. Donec semper dolor quis tellus scelerisque dictum. Cras posuere augue in turpis aliquet, sed mattis ante faucibus.&lt;/p&gt;&lt;p style=&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;&quot;&gt;Pellentesque dapibus felis nulla, id vehicula ligula bibendum sed. Vestibulum in quam sed magna auctor iaculis. Vestibulum fermentum rutrum volutpat. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut in sollicitudin mi. Sed elit lorem, ultricies in hendrerit a, gravida et lorem. Donec sollicitudin ultrices diam et pellentesque. Integer tortor orci, commodo in felis id, rhoncus viverra mi. Fusce risus ligula, ullamcorper vitae ligula id, dictum ornare risus. Mauris bibendum blandit elementum. Etiam nec orci lacinia ligula pulvinar sagittis nec sed felis. Duis pharetra lacinia mattis. Etiam euismod ante quis ultricies porta. Fusce nec felis et neque lobortis vulputate.&lt;/p&gt;', 1, '2021-08-04 11:55:08'),
(5, 'Drinks', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:02:01');

CREATE TABLE IF NOT EXISTS `clients` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `firstname` TEXT NOT NULL,
  `lastname` TEXT NOT NULL,
  `gender` TEXT NOT NULL,
  `contact` TEXT NOT NULL,
  `email` TEXT NOT NULL,
  `password` TEXT NOT NULL,
  `address` TEXT NOT NULL,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO `clients` (`id`, `firstname`, `lastname`, `gender`, `contact`, `email`, `password`, `address`, `date_created`) VALUES
(1, 'John', 'Smith', 'Male', '09123456789', 'jsmith@sample.com', '1254737c076cf867dc53d60a0364f38e', 'Sample Address', '2021-08-04 14:31:09');

CREATE TABLE IF NOT EXISTS `inventory` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `product_id` INTEGER NOT NULL,
  `type_name` TEXT DEFAULT NULL,
  `description` TEXT DEFAULT NULL,
  `price` REAL NOT NULL,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` TEXT DEFAULT NULL
);

INSERT OR IGNORE INTO `inventory` (`id`, `product_id`, `type_name`, `description`, `price`, `date_created`, `date_updated`) VALUES
(1, 1, 'Buffet', 'Good for 50 person', 3500, '2021-08-04 12:23:21', '2021-08-04 14:07:52'),
(2, 1, 'Packed', 'Good for 1 person with rice', 80, '2021-08-04 12:26:39', '2021-08-04 14:07:33'),
(3, 3, 'Buffet', 'Good 95 person', 1000, '2021-08-04 12:28:35', '2021-08-04 14:07:04'),
(4, 2, 'Buffet', '85 pieces', 1500, '2021-08-04 12:29:22', '2021-08-04 14:06:41'),
(5, 2, 'Packed', '1 piece with rice', 100, '2021-08-04 12:29:59', '2021-08-04 14:06:26'),
(6, 5, 'Serve', '1 Gallon good for 150 cups', 2000, '2021-08-04 12:30:57', '2021-08-04 14:06:05'),
(7, 4, 'Buffet', 'Good for 60 person', 2500, '2021-08-04 12:58:08', '2021-08-04 14:05:39'),
(8, 6, 'Canned', '12 oz', 45, '2021-08-04 12:59:14', '2021-08-04 14:05:20');

CREATE TABLE IF NOT EXISTS `orders` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `client_id` INTEGER NOT NULL,
  `event` TEXT NOT NULL,
  `venue` TEXT NOT NULL,
  `event_date` TEXT NOT NULL,
  `amount` REAL NOT NULL,
  `additional_remarks` TEXT DEFAULT NULL,
  `additional_amount` REAL NOT NULL DEFAULT 0,
  `status` INTEGER NOT NULL DEFAULT 0,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` TEXT DEFAULT NULL
);

INSERT OR IGNORE INTO `orders` (`id`, `client_id`, `event`, `venue`, `event_date`, `amount`, `additional_remarks`, `additional_amount`, `status`, `date_created`, `date_updated`) VALUES
(1, 1, 'Birthday Celebration', 'Sample Event Venue', '2021-12-08 10:00:00', 6250, 'Servers, utensils, and other Fees.', 2500, 1, '2021-08-04 15:32:25', '2021-08-04 15:46:34');

CREATE TABLE IF NOT EXISTS `order_list` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `order_id` INTEGER NOT NULL,
  `inventory_id` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `price` REAL NOT NULL,
  `total` REAL NOT NULL
);

INSERT OR IGNORE INTO `order_list` (`id`, `order_id`, `inventory_id`, `quantity`, `price`, `total`) VALUES
(1, 1, 7, 1, 2500, 2500),
(2, 1, 4, 1, 1500, 1500),
(3, 1, 8, 50, 45, 2250);

CREATE TABLE IF NOT EXISTS `products` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `category_id` INTEGER NOT NULL,
  `sub_category_id` INTEGER NOT NULL,
  `title` TEXT NOT NULL,
  `description` TEXT NOT NULL,
  `status` INTEGER NOT NULL DEFAULT 1,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO `products` (`id`, `category_id`, `sub_category_id`, `title`, `description`, `status`, `date_created`) VALUES
(1, 1, 2, 'Beef Steak', '&lt;p style=\&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;\&quot;&gt;Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed sed ex efficitur, sodales odio ac, fermentum purus. Vestibulum pretium mi dolor, varius bibendum nulla condimentum non. Aenean faucibus non leo in aliquet. Vestibulum luctus quis leo at pharetra. Donec a sapien sed est condimentum pulvinar. Vivamus ultrices fringilla massa nec varius. Aenean et convallis tellus. Donec semper dolor quis tellus scelerisque dictum. Cras posuere augue in turpis aliquet, sed mattis ante faucibus.&lt;/p&gt;&lt;p style=\&quot;margin-right: 0px; margin-bottom: 15px; margin-left: 0px; padding: 0px;\&quot;&gt;Pellentesque dapibus felis nulla, id vehicula ligula bibendum sed. Vestibulum in quam sed magna auctor iaculis. Vestibulum fermentum rutrum volutpat. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut in sollicitudin mi. Sed elit lorem, ultricies in hendrerit a, gravida et lorem. Donec sollicitudin ultrices diam et pellentesque. Integer tortor orci, commodo in felis id, rhoncus viverra mi. Fusce risus ligula, ullamcorper vitae ligula id, dictum ornare risus. Mauris bibendum blandit elementum. Etiam nec orci lacinia ligula pulvinar sagittis nec sed felis. Duis pharetra lacinia mattis. Etiam euismod ante quis ultricies porta. Fusce nec felis et neque lobortis vulputate.&lt;/p&gt;', 1, '2021-08-04 11:51:13'),
(2, 4, 0, 'Fried Chicken', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:00:32'),
(3, 4, 0, 'Chicken 101', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:06:41'),
(4, 1, 1, 'Crispy Roasted Pork', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:08:08'),
(5, 5, 3, 'Coffee 101', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:08:41'),
(6, 5, 4, 'Soda 101', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:09:03'),
(7, 5, 5, 'Wine 101', '&lt;p&gt;&lt;span style=\&quot;text-align: justify;\&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:09:29');

CREATE TABLE IF NOT EXISTS `sales` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `order_id` INTEGER NOT NULL,
  `total_amount` REAL NOT NULL,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO `sales` (`id`, `order_id`, `total_amount`, `date_created`) VALUES
(1, 1, 8250, '2021-08-04 14:59:53'),
(2, 1, 6250, '2021-08-04 15:32:25');

CREATE TABLE IF NOT EXISTS `sub_categories` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `parent_id` INTEGER NOT NULL,
  `sub_category` TEXT NOT NULL,
  `description` TEXT NOT NULL,
  `status` INTEGER NOT NULL DEFAULT 1,
  `date_created` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO `sub_categories` (`id`, `parent_id`, `sub_category`, `description`, `status`, `date_created`) VALUES
(1, 1, 'Pork', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 11:40:35'),
(2, 1, 'Beef', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed sed ex efficitur, sodales odio ac, fermentum purus. Vestibulum pretium mi dolor, varius bibendum nulla condimentum non. Aenean faucibus non leo in aliquet. Vestibulum luctus quis leo at pharetra. Donec a sapien sed est condimentum pulvinar. Vivamus ultrices fringilla massa nec varius. Aenean et convallis tellus. Donec semper dolor quis tellus scelerisque dictum. Cras posuere augue in turpis aliquet, sed mattis ante faucibus.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 11:47:06'),
(3, 5, 'Coffee', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:02:51'),
(4, 5, 'Soda', '&lt;p&gt;&lt;span style=&quot;text-align: justify;&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:03:44'),
(5, 5, 'Wine', '&lt;p&gt;&lt;span style=&quot;color: rgb(0, 0, 0); font-family: &amp;quot;Open Sans&amp;quot;, Arial, sans-serif; font-size: 14px; text-align: justify; background-color: rgb(255, 255, 255);&quot;&gt;Sed quam lorem, finibus vel sapien in, fermentum consectetur dolor. Sed in facilisis nulla. Cras fringilla sapien gravida est sollicitudin cursus. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Pellentesque et justo nec nisi eleifend auctor quis vitae ex. Donec tristique mattis libero ut porttitor. Curabitur convallis lectus eu purus laoreet, et pulvinar massa molestie. Nulla in tincidunt purus. In molestie porta ante et feugiat. Nullam facilisis lectus eu sem interdum, sed pulvinar arcu egestas.&lt;/span&gt;&lt;br&gt;&lt;/p&gt;', 1, '2021-08-04 12:04:43');

CREATE TABLE IF NOT EXISTS `system_info` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `meta_field` TEXT NOT NULL,
  `meta_value` TEXT NOT NULL
);

INSERT OR IGNORE INTO `system_info` (`id`, `meta_field`, `meta_value`) VALUES
(1, 'name', 'Online Catering Reservation System'),
(6, 'short_name', 'Food Catering'),
(11, 'logo', 'uploads/1628047500_catering.jpg'),
(13, 'user_avatar', 'uploads/user_avatar.jpg'),
(14, 'cover', 'uploads/1628047500_banner.jpg');

CREATE TABLE IF NOT EXISTS `users` (
  `id` INTEGER PRIMARY KEY AUTOINCREMENT,
  `firstname` TEXT NOT NULL,
  `lastname` TEXT NOT NULL,
  `username` TEXT NOT NULL,
  `password` TEXT NOT NULL,
  `avatar` TEXT DEFAULT NULL,
  `last_login` TEXT DEFAULT NULL,
  `type` INTEGER NOT NULL DEFAULT 0,
  `date_added` TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` TEXT DEFAULT NULL
);

INSERT OR IGNORE INTO `users` (`id`, `firstname`, `lastname`, `username`, `password`, `avatar`, `last_login`, `type`, `date_added`, `date_updated`) VALUES
(1, 'Adminstrator', 'Admin', 'admin', '0192023a7bbd73250516f069df18b500', 'uploads/1624240500_avatar.png', NULL, 1, '2021-01-20 14:02:37', '2021-06-21 09:55:07');

CREATE TRIGGER IF NOT EXISTS `trg_inventory_updated`
AFTER UPDATE ON `inventory`
WHEN NEW.`date_updated` IS OLD.`date_updated`
BEGIN
  UPDATE `inventory` SET `date_updated` = CURRENT_TIMESTAMP WHERE `id` = NEW.`id`;
END;

CREATE TRIGGER IF NOT EXISTS `trg_orders_updated`
AFTER UPDATE ON `orders`
WHEN NEW.`date_updated` IS OLD.`date_updated`
BEGIN
  UPDATE `orders` SET `date_updated` = CURRENT_TIMESTAMP WHERE `id` = NEW.`id`;
END;

CREATE TRIGGER IF NOT EXISTS `trg_users_updated`
AFTER UPDATE ON `users`
WHEN NEW.`date_updated` IS OLD.`date_updated`
BEGIN
  UPDATE `users` SET `date_updated` = CURRENT_TIMESTAMP WHERE `id` = NEW.`id`;
END;
