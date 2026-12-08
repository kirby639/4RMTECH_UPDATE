-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 10:24 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `4rm_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `entity_type` varchar(30) DEFAULT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `message` varchar(500) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `activity_log`
--
DELIMITER $$
CREATE TRIGGER `trg_activity_log_no_delete` BEFORE DELETE ON `activity_log` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'activity_log is append-only.'
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_activity_log_no_update` BEFORE UPDATE ON `activity_log` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'activity_log is append-only.'
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `counters`
--

CREATE TABLE `counters` (
  `name` varchar(20) NOT NULL,
  `value` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `counters`
--

INSERT INTO `counters` (`name`, `value`) VALUES
('DR', 0),
('P', 0),
('R', 0),
('RT', 0),
('S', 0),
('SH', 0),
('SKU', 0);

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category` varchar(80) NOT NULL DEFAULT '',
  `min_stock` int(11) NOT NULL DEFAULT 0,
  `unit_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `barcode` varchar(64) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `success` tinyint(1) NOT NULL,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_orders`
--

CREATE TABLE `purchase_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `po_number` varchar(30) NOT NULL,
  `requisition_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'for_approval',
  `payment_method` varchar(20) DEFAULT NULL,
  `payment_ref` varchar(60) DEFAULT NULL,
  `eta_date` date DEFAULT NULL,
  `requested_by` bigint(20) UNSIGNED NOT NULL,
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_lines`
--

CREATE TABLE `purchase_order_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_order_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `qty_requested` int(11) NOT NULL,
  `qty_ordered` int(11) NOT NULL,
  `received_qty` int(11) NOT NULL DEFAULT 0,
  `unit_cost` decimal(12,2) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `receipt_scans`
--

CREATE TABLE `receipt_scans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `image_mime` varchar(30) NOT NULL,
  `image_hash` char(64) NOT NULL,
  `active_hash` char(64) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `ai_status` varchar(20) NOT NULL DEFAULT 'not_run',
  `purchase_order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `document_no` varchar(64) DEFAULT NULL,
  `confirmed_doc_key` varchar(64) DEFAULT NULL,
  `document_date` date DEFAULT NULL,
  `notes` varchar(500) DEFAULT NULL,
  `raw_ai_output` text DEFAULT NULL,
  `ai_called_at` datetime DEFAULT NULL,
  `ai_error` varchar(300) DEFAULT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `confirmed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `rejected_by` bigint(20) UNSIGNED DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `reject_reason` varchar(500) DEFAULT NULL,
  `submitted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `receipt_scan_lines`
--

CREATE TABLE `receipt_scan_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scan_id` bigint(20) UNSIGNED NOT NULL,
  `line_no` int(11) NOT NULL,
  `item_text` varchar(200) DEFAULT NULL,
  `item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `qty` int(11) NOT NULL DEFAULT 0,
  `damaged_qty` int(11) NOT NULL DEFAULT 0,
  `unit_cost` decimal(12,2) DEFAULT NULL,
  `confidence` decimal(3,2) DEFAULT NULL,
  `new_name` varchar(150) DEFAULT NULL,
  `new_category` varchar(80) DEFAULT NULL,
  `new_code` varchar(50) DEFAULT NULL,
  `new_price` decimal(12,2) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `requisitions`
--

CREATE TABLE `requisitions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `req_no` varchar(20) NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `priority` varchar(10) NOT NULL DEFAULT 'Normal',
  `status` varchar(20) NOT NULL DEFAULT 'for_approval',
  `requested_by` bigint(20) UNSIGNED NOT NULL,
  `dr_no` varchar(20) DEFAULT NULL,
  `delivered_by` bigint(20) UNSIGNED DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_no` varchar(20) NOT NULL,
  `sold_at` datetime NOT NULL DEFAULT current_timestamp(),
  `sold_by` bigint(20) UNSIGNED NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `payment_method` varchar(10) NOT NULL,
  `payment_ref` varchar(60) DEFAULT NULL,
  `total_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount_status` varchar(10) NOT NULL DEFAULT 'none',
  `discount_decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `discount_decided_at` datetime DEFAULT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'open',
  `shift_id` bigint(20) UNSIGNED DEFAULT NULL,
  `voided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `voided_at` datetime DEFAULT NULL,
  `void_reason` varchar(255) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `sale_lines`
--

CREATE TABLE `sale_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `line_no` int(11) NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `list_price` decimal(12,2) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `unit_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(14,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `sale_returns`
--

CREATE TABLE `sale_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `return_no` varchar(20) NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `returned_at` datetime NOT NULL DEFAULT current_timestamp(),
  `returned_by` bigint(20) UNSIGNED NOT NULL,
  `reason` varchar(200) NOT NULL,
  `refund_method` varchar(10) NOT NULL,
  `refund_ref` varchar(60) DEFAULT NULL,
  `refund_total` decimal(14,2) NOT NULL,
  `shift_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'pending',
  `decided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `decided_at` datetime DEFAULT NULL,
  `reject_reason` varchar(200) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `sale_return_lines`
--

CREATE TABLE `sale_return_lines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `return_id` bigint(20) UNSIGNED NOT NULL,
  `sale_line_id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `line_total` decimal(14,2) NOT NULL,
  `restock` tinyint(1) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `shifts`
--

CREATE TABLE `shifts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shift_no` varchar(20) NOT NULL,
  `closed_by` bigint(20) UNSIGNED NOT NULL,
  `closed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `period_start` datetime DEFAULT NULL,
  `period_end` datetime DEFAULT NULL,
  `sales_count` int(11) NOT NULL DEFAULT 0,
  `voided_count` int(11) NOT NULL DEFAULT 0,
  `gross_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `cash_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `gcash_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `card_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `cash_counted` decimal(14,2) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `returns_count` int(11) NOT NULL DEFAULT 0,
  `refund_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `refund_cash` decimal(14,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shop_settings`
--

CREATE TABLE `shop_settings` (
  `setting_key` varchar(50) NOT NULL,
  `setting_value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_settings`
--

INSERT INTO `shop_settings` (`setting_key`, `setting_value`) VALUES
('min_confidence', '0.70'),
('shop_name', '4RMTECH Gadgets'),
('warehouse_name', 'Warehouse');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `item_id` bigint(20) UNSIGNED NOT NULL,
  `movement_type` varchar(20) NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_cost` decimal(12,2) DEFAULT NULL,
  `ref_type` varchar(30) DEFAULT NULL,
  `ref_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Triggers `stock_movements`
--
DELIMITER $$
CREATE TRIGGER `trg_stock_movements_no_delete` BEFORE DELETE ON `stock_movements` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'stock_movements is append-only: add a correcting movement instead.'
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_stock_movements_no_update` BEFORE UPDATE ON `stock_movements` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'stock_movements is append-only: add a correcting movement instead.'
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_login_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `password_hash`, `role`, `is_active`, `must_change_password`, `created_at`, `last_login_at`) VALUES
(1, 'owner', 'Owner Name', '$2y$12$0ct.VLssuw6Y3ikjiltoseLawEQ4e/K3VCOotSFbNeOKGjcbIM2nW', 'owner', 1, 0, '2026-12-05 04:34:15', '2026-12-07 05:06:20'),
(2, 'manager', 'Manager Name', '$2y$12$ue.j7NfPtoI6t2.BEWwJxOJilYnC0jtA1ZPf75ylq0CeXWSzrdlaO', 'manager', 1, 0, '2026-12-05 04:34:29', '2026-12-07 05:07:49'),
(3, 'emma', 'Emma', '$2y$12$eVJLTGoLNpCCM5bsyaetzuqVheazkQHwQxhmp1eQPZotFsOgtIHj2', 'employee', 1, 0, '2026-12-05 04:34:45', '2026-12-07 05:05:50'),
(4, 'akira', 'Kirby', '$2y$12$HJnJ4iBLCeFmef4K0rDVf.LVzOJBSK/Qp9rq05JFO5UwvO9OmOr1i', 'manager', 0, 0, '2026-12-05 04:35:49', '2026-12-05 04:35:55'),
(5, 'grace', 'Grace', '$2y$12$bDcv18ofzzQ5BHYzHDp4pOCeoDj.zP5xAhAju7Z9ocEkZFUuzDI/q', 'employee', 1, 1, '2026-12-06 06:30:56', '2026-12-06 06:31:07');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_low_stock`
-- (See below for the actual view)
--
CREATE TABLE `v_low_stock` (
`item_id` bigint(20) unsigned
,`code` varchar(50)
,`name` varchar(150)
,`category` varchar(80)
,`min_stock` int(11)
,`unit_cost` decimal(12,2)
,`on_hand` bigint(21)
,`reserved` bigint(21)
,`available` bigint(21)
,`quarantined` bigint(21)
,`is_low_stock` int(2)
,`stock_value` decimal(44,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_stock_levels`
-- (See below for the actual view)
--
CREATE TABLE `v_stock_levels` (
`item_id` bigint(20) unsigned
,`code` varchar(50)
,`name` varchar(150)
,`category` varchar(80)
,`min_stock` int(11)
,`unit_cost` decimal(12,2)
,`on_hand` bigint(21)
,`reserved` bigint(21)
,`available` bigint(21)
,`quarantined` bigint(21)
,`is_low_stock` int(2)
,`stock_value` decimal(44,2)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_al_user` (`user_id`),
  ADD KEY `ix_al_created` (`created_at`),
  ADD KEY `ix_al_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `counters`
--
ALTER TABLE `counters`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_items_code` (`code`),
  ADD UNIQUE KEY `uq_items_barcode` (`barcode`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_login_user_time` (`username`,`attempted_at`),
  ADD KEY `ix_login_ip_time` (`ip`,`attempted_at`);

--
-- Indexes for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_po_number` (`po_number`),
  ADD KEY `fk_po_rq` (`requisition_id`),
  ADD KEY `fk_po_user` (`requested_by`),
  ADD KEY `fk_po_dec` (`decided_by`),
  ADD KEY `ix_po_status` (`status`);

--
-- Indexes for table `purchase_order_lines`
--
ALTER TABLE `purchase_order_lines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pol` (`purchase_order_id`,`item_id`),
  ADD KEY `fk_pol_item` (`item_id`);

--
-- Indexes for table `receipt_scans`
--
ALTER TABLE `receipt_scans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rs_active_hash` (`active_hash`),
  ADD UNIQUE KEY `uq_rs_doc_key` (`confirmed_doc_key`),
  ADD KEY `fk_rs_po` (`purchase_order_id`),
  ADD KEY `fk_rs_up` (`uploaded_by`),
  ADD KEY `fk_rs_cf` (`confirmed_by`),
  ADD KEY `fk_rs_rj` (`rejected_by`),
  ADD KEY `ix_rs_status_created` (`status`,`created_at`);

--
-- Indexes for table `receipt_scan_lines`
--
ALTER TABLE `receipt_scan_lines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rsl` (`scan_id`,`line_no`),
  ADD KEY `fk_rsl_item` (`item_id`);

--
-- Indexes for table `requisitions`
--
ALTER TABLE `requisitions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rq_no` (`req_no`),
  ADD UNIQUE KEY `uq_rq_dr` (`dr_no`),
  ADD KEY `fk_rq_user` (`requested_by`),
  ADD KEY `fk_rq_dby` (`delivered_by`),
  ADD KEY `ix_rq_item_status` (`item_id`,`status`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sales_no` (`sale_no`),
  ADD KEY `fk_sale_user` (`sold_by`),
  ADD KEY `ix_sales_status` (`status`),
  ADD KEY `ix_sales_sold_at` (`sold_at`),
  ADD KEY `ix_sales_shift` (`shift_id`);

--
-- Indexes for table `sale_lines`
--
ALTER TABLE `sale_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_sl_sale` (`sale_id`),
  ADD KEY `ix_sl_item` (`item_id`);

--
-- Indexes for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ret_no` (`return_no`),
  ADD KEY `fk_ret_user` (`returned_by`),
  ADD KEY `ix_ret_sale` (`sale_id`),
  ADD KEY `ix_ret_shift` (`shift_id`),
  ADD KEY `fk_ret_decider` (`decided_by`);

--
-- Indexes for table `sale_return_lines`
--
ALTER TABLE `sale_return_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rl_item` (`item_id`),
  ADD KEY `ix_rl_ret` (`return_id`),
  ADD KEY `ix_rl_line` (`sale_line_id`);

--
-- Indexes for table `shifts`
--
ALTER TABLE `shifts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_shifts_no` (`shift_no`),
  ADD KEY `fk_shift_user` (`closed_by`);

--
-- Indexes for table `shop_settings`
--
ALTER TABLE `shop_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sm_user` (`created_by`),
  ADD KEY `ix_sm_item` (`item_id`),
  ADD KEY `ix_sm_ref` (`ref_type`,`ref_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_order_lines`
--
ALTER TABLE `purchase_order_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `receipt_scans`
--
ALTER TABLE `receipt_scans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `receipt_scan_lines`
--
ALTER TABLE `receipt_scan_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `requisitions`
--
ALTER TABLE `requisitions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_lines`
--
ALTER TABLE `sale_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_returns`
--
ALTER TABLE `sale_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_return_lines`
--
ALTER TABLE `sale_return_lines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shifts`
--
ALTER TABLE `shifts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Structure for view `v_low_stock`
--
DROP TABLE IF EXISTS `v_low_stock`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_low_stock`  AS SELECT `v_stock_levels`.`item_id` AS `item_id`, `v_stock_levels`.`code` AS `code`, `v_stock_levels`.`name` AS `name`, `v_stock_levels`.`category` AS `category`, `v_stock_levels`.`min_stock` AS `min_stock`, `v_stock_levels`.`unit_cost` AS `unit_cost`, `v_stock_levels`.`on_hand` AS `on_hand`, `v_stock_levels`.`reserved` AS `reserved`, `v_stock_levels`.`available` AS `available`, `v_stock_levels`.`quarantined` AS `quarantined`, `v_stock_levels`.`is_low_stock` AS `is_low_stock`, `v_stock_levels`.`stock_value` AS `stock_value` FROM `v_stock_levels` WHERE `v_stock_levels`.`is_low_stock` = 1 ;

-- --------------------------------------------------------

--
-- Structure for view `v_stock_levels`
--
DROP TABLE IF EXISTS `v_stock_levels`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stock_levels`  AS SELECT `i`.`id` AS `item_id`, `i`.`code` AS `code`, `i`.`name` AS `name`, `i`.`category` AS `category`, `i`.`min_stock` AS `min_stock`, `i`.`unit_cost` AS `unit_cost`, cast(coalesce(`m`.`on_hand`,0) as signed) AS `on_hand`, cast(coalesce(`r`.`reserved`,0) as signed) AS `reserved`, cast(coalesce(`m`.`on_hand`,0) - coalesce(`r`.`reserved`,0) as signed) AS `available`, cast(coalesce(`m`.`quarantined`,0) as signed) AS `quarantined`, CASE WHEN coalesce(`m`.`on_hand`,0) - coalesce(`r`.`reserved`,0) <= `i`.`min_stock` THEN 1 ELSE 0 END AS `is_low_stock`, coalesce(`m`.`on_hand`,0) * `i`.`unit_cost` AS `stock_value` FROM ((`items` `i` left join (select `stock_movements`.`item_id` AS `item_id`,sum(case when `stock_movements`.`movement_type` in ('receipt','issue','adjustment') then `stock_movements`.`qty` else 0 end) AS `on_hand`,sum(case when `stock_movements`.`movement_type` in ('damaged','quarantine_out') then `stock_movements`.`qty` else 0 end) AS `quarantined` from `stock_movements` group by `stock_movements`.`item_id`) `m` on(`m`.`item_id` = `i`.`id`)) left join (select `requisitions`.`item_id` AS `item_id`,sum(`requisitions`.`qty`) AS `reserved` from `requisitions` where `requisitions`.`status` = 'ready_to_deliver' group by `requisitions`.`item_id`) `r` on(`r`.`item_id` = `i`.`id`)) WHERE `i`.`is_active` = 1 ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `fk_al_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `purchase_orders`
--
ALTER TABLE `purchase_orders`
  ADD CONSTRAINT `fk_po_dec` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_po_rq` FOREIGN KEY (`requisition_id`) REFERENCES `requisitions` (`id`),
  ADD CONSTRAINT `fk_po_user` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `purchase_order_lines`
--
ALTER TABLE `purchase_order_lines`
  ADD CONSTRAINT `fk_pol_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_pol_po` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`);

--
-- Constraints for table `receipt_scans`
--
ALTER TABLE `receipt_scans`
  ADD CONSTRAINT `fk_rs_cf` FOREIGN KEY (`confirmed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_rs_po` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`),
  ADD CONSTRAINT `fk_rs_rj` FOREIGN KEY (`rejected_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_rs_up` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `receipt_scan_lines`
--
ALTER TABLE `receipt_scan_lines`
  ADD CONSTRAINT `fk_rsl_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_rsl_scan` FOREIGN KEY (`scan_id`) REFERENCES `receipt_scans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `requisitions`
--
ALTER TABLE `requisitions`
  ADD CONSTRAINT `fk_rq_dby` FOREIGN KEY (`delivered_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_rq_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_rq_user` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `fk_sale_shift` FOREIGN KEY (`shift_id`) REFERENCES `shifts` (`id`),
  ADD CONSTRAINT `fk_sale_user` FOREIGN KEY (`sold_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sale_lines`
--
ALTER TABLE `sale_lines`
  ADD CONSTRAINT `fk_sl_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_sl_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`);

--
-- Constraints for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD CONSTRAINT `fk_ret_decider` FOREIGN KEY (`decided_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_ret_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`),
  ADD CONSTRAINT `fk_ret_shift` FOREIGN KEY (`shift_id`) REFERENCES `shifts` (`id`),
  ADD CONSTRAINT `fk_ret_user` FOREIGN KEY (`returned_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sale_return_lines`
--
ALTER TABLE `sale_return_lines`
  ADD CONSTRAINT `fk_rl_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_rl_line` FOREIGN KEY (`sale_line_id`) REFERENCES `sale_lines` (`id`),
  ADD CONSTRAINT `fk_rl_ret` FOREIGN KEY (`return_id`) REFERENCES `sale_returns` (`id`);

--
-- Constraints for table `shifts`
--
ALTER TABLE `shifts`
  ADD CONSTRAINT `fk_shift_user` FOREIGN KEY (`closed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `fk_sm_item` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  ADD CONSTRAINT `fk_sm_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
