-- Schema and non-personal reference data only. No users, patients or credentials.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `address_states` (
  `id` int(11) NOT NULL,
  `state_name` varchar(50) NOT NULL,
  `state_code` char(3) NOT NULL,
  `gst_code` int(11) NOT NULL,
  `last_id` varchar(10) DEFAULT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active',
  `is_deleted` int(11) NOT NULL DEFAULT 0 COMMENT '	0=present,1=deleted',
  `remarks` varchar(100) NOT NULL,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `admin_updates` (
  `id` int(11) NOT NULL,
  `updated_by` varchar(50) NOT NULL,
  `update_text` mediumtext NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE `consultations` (
  `id` int(11) NOT NULL,
  `consultationid` int(11) NOT NULL,
  `recomended_by_user_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `site_id` int(11) NOT NULL,
  `prior_issues` mediumtext DEFAULT NULL,
  `scan_3d_parameter` int(2) DEFAULT 0 COMMENT '0=no, 1=yes',
  `scan_3d_left_foot_type` varchar(50) DEFAULT NULL,
  `scan_3d_left_arch_type` varchar(50) DEFAULT NULL,
  `scan_3d_left_heel_angle` varchar(50) DEFAULT NULL,
  `scan_3d_right_foot_type` varchar(50) DEFAULT NULL,
  `scan_3d_right_arch_type` varchar(50) DEFAULT NULL,
  `scan_3d_right_heel_angle` varchar(50) DEFAULT NULL,
  `scan_3d_file` mediumtext DEFAULT NULL,
  `scan_planter_pressure_parameters` int(2) DEFAULT 0 COMMENT '0=no, 1=yes',
  `scan_planter_pressure_left_morpho_type` varchar(50) DEFAULT NULL,
  `scan_planter_pressure_left_max_pressure` varchar(50) DEFAULT NULL,
  `scan_planter_pressure_right_morpho_type` varchar(50) DEFAULT NULL,
  `scan_planter_pressure_right_max_pressure` varchar(50) DEFAULT NULL,
  `scan_planter_pressure_file` mediumtext DEFAULT NULL,
  `ankle_brachial_index` int(2) NOT NULL DEFAULT 0,
  `ankle_brachial_left_dorsalis_pedis` int(11) DEFAULT NULL,
  `ankle_brachial_left_arm_ap` int(11) DEFAULT NULL,
  `ankle_brachial_right_dorsalis_pedis` int(11) DEFAULT NULL,
  `ankle_brachial_right_arm_ap` int(11) DEFAULT NULL,
  `summary_report` longtext NOT NULL,
  `prescriptions` longtext NOT NULL,
  `is_report_finalized` int(2) NOT NULL DEFAULT 0 COMMENT '0=no, 1=yes',
  `report_file` mediumtext NOT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '	0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `customer_invoices` (
  `id` int(11) NOT NULL,
  `customerinvoiceuid` int(11) NOT NULL,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `customer_name` varchar(50) NOT NULL,
  `gst` varchar(15) NOT NULL,
  `address` varchar(200) NOT NULL,
  `address_state` int(11) NOT NULL,
  `address_city` varchar(50) NOT NULL,
  `address_pin` char(6) NOT NULL,
  `supply_place` int(11) NOT NULL,
  `is_igst` int(2) NOT NULL DEFAULT 0,
  `taxable_amount` float NOT NULL DEFAULT 0,
  `tax` float NOT NULL DEFAULT 0,
  `adjustment` float NOT NULL DEFAULT 0,
  `total_amount` float NOT NULL DEFAULT 0,
  `grand_total` float NOT NULL DEFAULT 0,
  `is_invoice_generated` int(2) NOT NULL DEFAULT 0,
  `invoice_file` mediumtext NOT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1,
  `is_deleted` int(2) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `customer_invoice_items` (
  `id` int(11) NOT NULL,
  `customer_invoice_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` float NOT NULL,
  `cgst` float NOT NULL DEFAULT 0,
  `sgst` float NOT NULL DEFAULT 0,
  `igst` float NOT NULL DEFAULT 0,
  `amount` float NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `allow` int(2) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `inventoryid` int(11) NOT NULL,
  `site_id` int(11) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `inventory_transactions` (
  `id` int(11) NOT NULL,
  `transactionid` int(11) NOT NULL,
  `inventory_id` int(11) DEFAULT NULL,
  `site_id` int(11) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `old_quantity` int(11) NOT NULL,
  `new_quantity` int(11) NOT NULL,
  `change_quantity` int(11) DEFAULT NULL,
  `transaction_type` int(2) NOT NULL COMMENT '0=incoming,1=outgoing',
  `amount` float DEFAULT NULL,
  `invoice` varchar(50) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `menus` (
  `menu_id` int(11) NOT NULL,
  `menu_name` varchar(50) NOT NULL,
  `primary_secondary` varchar(50) NOT NULL,
  `link_to` varchar(255) NOT NULL,
  `is_trashed` int(11) NOT NULL DEFAULT 0,
  `is_deleted` int(11) NOT NULL DEFAULT 0,
  `updated_by` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `metas` (
  `meta_id` int(11) NOT NULL,
  `meta_unique_name` varchar(100) NOT NULL,
  `attr_type` varchar(50) NOT NULL,
  `attr_value` varchar(255) NOT NULL,
  `content` mediumtext NOT NULL,
  `updated_by` varchar(50) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `online_users` (
  `id` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` varchar(200) NOT NULL,
  `address_state` int(11) NOT NULL,
  `address_city` varchar(50) NOT NULL,
  `address_pin` char(6) NOT NULL,
  `patients` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`patients`)),
  `is_business_or_person` int(2) NOT NULL DEFAULT 0 COMMENT '0=person,1=business',
  `registered_on` timestamp NOT NULL DEFAULT current_timestamp(),
  `remarks` varchar(200) NOT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '	0=inactive,1=active',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL DEFAULT 1,
  `updated_by` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `pages` (
  `page_id` int(11) NOT NULL,
  `page_unique_name` varchar(50) NOT NULL,
  `page_title` varchar(255) NOT NULL,
  `slug` varchar(250) NOT NULL,
  `page_htmls` longtext NOT NULL,
  `page_content` longtext NOT NULL,
  `featured_image` mediumtext NOT NULL,
  `updated_by` varchar(255) NOT NULL,
  `is_trashed` int(11) NOT NULL DEFAULT 0,
  `is_deleted` int(11) NOT NULL DEFAULT 0,
  `meta_unique_name` varchar(100) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `online_user_id` int(11) DEFAULT NULL,
  `patientid` int(11) NOT NULL,
  `uhid` char(20) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `gender` varchar(2) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `alt_phone` varchar(15) DEFAULT NULL,
  `whatsapp_no` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `address_state` int(11) NOT NULL,
  `address_city` varchar(50) NOT NULL,
  `address_pin` char(6) NOT NULL,
  `age` int(3) NOT NULL,
  `height` int(3) DEFAULT NULL COMMENT 'in cm',
  `weight` int(3) DEFAULT NULL COMMENT 'in kg',
  `is_diabetic` int(2) DEFAULT 0 COMMENT '0=not diabetic,1=diabetic',
  `diabetic_type` varchar(50) DEFAULT NULL,
  `diabetic_years` char(5) DEFAULT NULL,
  `diabetic_level` varchar(50) DEFAULT NULL,
  `diabetic_value` int(5) DEFAULT NULL,
  `is_inherited` int(2) DEFAULT NULL COMMENT '0=not inherited,1=inherited',
  `is_foot_examination_done` int(2) DEFAULT NULL COMMENT '0=not done, 1=done',
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(60) NOT NULL,
  `description` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `prior_issues` (
  `id` int(11) NOT NULL,
  `issue_name` varchar(50) NOT NULL,
  `issue_slug` varchar(50) NOT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `product_name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `product_color` varchar(15) NOT NULL,
  `product_images` varchar(250) DEFAULT NULL,
  `type` int(2) NOT NULL COMMENT '0=women,1=men,2=orthotics,3=custom',
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `technology` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`technology`)),
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `pathology` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`pathology`)),
  `price` float NOT NULL,
  `discounted_price` float NOT NULL,
  `tax1_percent` float NOT NULL DEFAULT 0 COMMENT 'cgst',
  `tax2_percent` float NOT NULL DEFAULT 0 COMMENT 'sgst',
  `igst_percent` float NOT NULL DEFAULT 0,
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `product_categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `category_image` mediumtext DEFAULT NULL,
  `color_code` varchar(10) DEFAULT NULL COMMENT '#566B30',
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `saleid` int(11) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `patient_id` int(11) NOT NULL,
  `site_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `consultation_id` int(11) DEFAULT NULL,
  `is_purchased_online` int(2) NOT NULL DEFAULT 0 COMMENT '0=no,1=yes',
  `total_amount` float NOT NULL,
  `adjustment` float NOT NULL DEFAULT 0,
  `grand_total` float NOT NULL,
  `is_consent_done` int(2) NOT NULL DEFAULT 0 COMMENT '0=no, 1=yes',
  `consent_file` mediumtext NOT NULL,
  `is_sale_finalized` int(2) NOT NULL DEFAULT 0 COMMENT '0=no, 1=yes',
  `sale_file` mediumtext NOT NULL COMMENT 'invoice_file',
  `is_active` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(11) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `remarks` varchar(200) NOT NULL,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `sales_items` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` int(11) NOT NULL,
  `tax` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `amount` double NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `sites` (
  `id` int(11) NOT NULL,
  `site_id` varchar(12) NOT NULL,
  `site_name` varchar(50) NOT NULL,
  `site_logo` mediumtext DEFAULT NULL,
  `ref_person_name` varchar(50) DEFAULT NULL,
  `ref_person_details` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `address_state` int(11) NOT NULL,
  `address_city` varchar(50) NOT NULL,
  `address_pin` char(6) NOT NULL,
  `color_code` varchar(10) NOT NULL DEFAULT '#566B30',
  `remarks` varchar(200) DEFAULT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `support_tickets` (
  `id` int(11) NOT NULL,
  `ticketid` varchar(50) NOT NULL,
  `reply_to_id` int(11) DEFAULT NULL,
  `site_name` varchar(50) NOT NULL,
  `site_url` varchar(100) NOT NULL,
  `title` varchar(50) NOT NULL,
  `issue_type` varchar(50) NOT NULL,
  `description` mediumtext NOT NULL,
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`attachments`)),
  `status` varchar(10) NOT NULL DEFAULT 'Pending',
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `systemv` (
  `id` int(11) NOT NULL,
  `variable` varchar(50) NOT NULL,
  `value` mediumtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_group` int(11) DEFAULT NULL,
  `treatment_site` int(11) DEFAULT NULL,
  `user_designation` int(11) DEFAULT NULL,
  `userid` varchar(50) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `aadhaar_no` char(12) DEFAULT NULL,
  `pan_no` char(10) DEFAULT NULL,
  `phone` varchar(15) NOT NULL,
  `whatsapp_no` varchar(15) DEFAULT NULL,
  `alt_phone` varchar(15) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `address_state` int(11) DEFAULT NULL,
  `address_city` varchar(50) NOT NULL,
  `address_pin` char(6) NOT NULL,
  `profile_image` mediumtext DEFAULT NULL,
  `aadhaar_image` mediumtext DEFAULT NULL,
  `pan_image` mediumtext DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `twitter_url` varchar(255) DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `linkedin_url` varchar(255) DEFAULT NULL,
  `remarks` varchar(200) NOT NULL,
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '0=inactive,1=active	',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `def_pass` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `user_designations` (
  `id` int(11) NOT NULL,
  `designation_name` varchar(50) NOT NULL,
  `default_honorifics` varchar(5) NOT NULL,
  `default_user_group` int(11) DEFAULT NULL,
  `is_consultant` int(2) NOT NULL DEFAULT 0 COMMENT '0=no, 1=yes',
  `remarks` varchar(200) NOT NULL,
  `color_code` varchar(10) NOT NULL DEFAULT '#566B30',
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '	0=inactive,1=active',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `user_groups` (
  `id` int(11) NOT NULL,
  `group_name` varchar(50) NOT NULL,
  `is_super_admin` int(1) NOT NULL DEFAULT 0 COMMENT '0=not super admin,1=super admin',
  `remarks` varchar(200) DEFAULT NULL,
  `color_code` varchar(10) NOT NULL DEFAULT '#566B30',
  `is_active` int(2) NOT NULL DEFAULT 1 COMMENT '	0=inactive,1=active',
  `is_deleted` int(2) NOT NULL DEFAULT 0 COMMENT '0=present,1=deleted	',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `allow` int(2) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `address_states`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `state_code` (`state_code`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`);

ALTER TABLE `admin_updates`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `consultations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `public_id` (`consultationid`);

ALTER TABLE `customer_invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ciid` (`customerinvoiceuid`);

ALTER TABLE `customer_invoice_items`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_group_permission` (`group_id`,`permission_id`);

ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `inventoryid` (`inventoryid`);

ALTER TABLE `inventory_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactionid` (`transactionid`);

ALTER TABLE `menus`
  ADD PRIMARY KEY (`menu_id`);

ALTER TABLE `metas`
  ADD PRIMARY KEY (`meta_id`);

ALTER TABLE `online_users`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `pages`
  ADD PRIMARY KEY (`page_id`),
  ADD UNIQUE KEY `page_unique_name` (`page_unique_name`);

ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uhid` (`uhid`),
  ADD UNIQUE KEY `patientid` (`patientid`);

ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

ALTER TABLE `prior_issues`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `issue_slug` (`issue_slug`);

ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saleid` (`saleid`);

ALTER TABLE `sales_items`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `sites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `site_id` (`site_id`),
  ADD KEY `sites_ibfk_1` (`address_state`);

ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticketid` (`ticketid`);

ALTER TABLE `systemv`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variable` (`variable`);

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_username` (`userid`),
  ADD KEY `user_type` (`user_group`),
  ADD KEY `users_ibfk_2` (`treatment_site`),
  ADD KEY `user_designation` (`user_designation`),
  ADD KEY `address_state` (`address_state`);

ALTER TABLE `user_designations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `default_user_group` (`default_user_group`);

ALTER TABLE `user_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`);

ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_permission` (`user_id`,`permission_id`);

ALTER TABLE `address_states`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `admin_updates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `consultations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `customer_invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `customer_invoice_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `inventory_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `menus`
  MODIFY `menu_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `metas`
  MODIFY `meta_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `online_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `pages`
  MODIFY `page_id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `prior_issues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `product_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `sales_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `sites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `support_tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `systemv`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `user_designations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `address_states`
  ADD CONSTRAINT `address_states_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `address_states_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

ALTER TABLE `sites`
  ADD CONSTRAINT `sites_ibfk_1` FOREIGN KEY (`address_state`) REFERENCES `address_states` (`id`) ON UPDATE CASCADE;

ALTER TABLE `user_designations`
  ADD CONSTRAINT `user_designations_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `user_designations_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `user_designations_ibfk_3` FOREIGN KEY (`default_user_group`) REFERENCES `user_groups` (`id`) ON UPDATE CASCADE;

ALTER TABLE `user_groups`
  ADD CONSTRAINT `user_groups_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `user_groups_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;
INSERT INTO `address_states` (`id`, `state_name`, `state_code`, `gst_code`, `last_id`, `is_active`, `is_deleted`, `remarks`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Andhra Pradesh', 'AP', 37, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(2, 'Arunachal Pradesh', 'AR', 12, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(3, 'Assam', 'AS', 18, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(4, 'Bihar', 'BR', 10, '01', 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(5, 'Chhattisgarh', 'CG', 22, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(6, 'Goa', 'GA', 30, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(7, 'Gujarat', 'GJ', 24, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(8, 'Haryana', 'HR', 6, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(9, 'Himachal Pradesh', 'HP', 2, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(10, 'Jharkhand', 'JH', 20, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(11, 'Karnataka', 'KA', 29, '01', 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(12, 'Kerala', 'KL', 32, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(13, 'Madhya Pradesh', 'MP', 23, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(14, 'Maharashtra', 'MH', 27, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(15, 'Manipur', 'MN', 14, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(16, 'Meghalaya', 'ML', 17, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(17, 'Mizoram', 'MZ', 15, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(18, 'Nagaland', 'NL', 13, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(19, 'Odisha', 'OD', 21, '06', 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(20, 'Punjab', 'PB', 3, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(21, 'Rajasthan', 'RJ', 8, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(22, 'Sikkim', 'SK', 11, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(23, 'Tamil Nadu', 'TN', 33, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(24, 'Telangana', 'TG', 36, '05', 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(25, 'Tripura', 'TR', 16, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(26, 'Uttar Pradesh', 'UP', 9, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(27, 'Uttarakhand', 'UK', 5, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(28, 'West Bengal', 'WB', 19, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(29, 'Andaman and Nicobar Islands', 'AN', 35, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(30, 'Chandigarh', 'CH', 4, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(31, 'Dadra and Nagar Haveli and Daman and Diu', 'DN', 26, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(32, 'Delhi', 'DL', 7, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(33, 'Jammu and Kashmir', 'JK', 1, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:08:43'),
(34, 'Ladakh', 'LA', 38, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(35, 'Lakshadweep', 'LD', 31, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33'),
(36, 'Puducherry', 'PY', 34, NULL, 1, 0, '', 1, 1, '2025-07-08 20:43:11', '2025-10-07 02:20:33');
INSERT INTO `permissions` (`id`, `name`, `slug`, `description`) VALUES
(1, 'User Groups', 'user_group:create', 'This permissions lets User create User Group.'),
(2, 'User Groups', 'user_group:update', 'This permissions lets User update User Group & their permissions.'),
(3, 'User Groups', 'user_group:delete', 'This permissions lets User delete User Groups.'),
(4, 'Treatment Sites', 'treatment_site:create', 'This permissions lets User create Treatment Sites.'),
(5, 'Treatment Sites', 'treatment_site:update', 'This permissions lets User update Treatment Sites.'),
(6, 'Treatment Sites', 'treatment_site:delete', 'This permissions lets User delete Treatment Sites.'),
(7, 'Web Pages', 'pages:create', 'This permissions lets User create Web Pages for the website.'),
(8, 'Web Pages', 'pages:update', 'This permissions lets User update Web Pages for the website.'),
(9, 'Web Pages', 'pages:delete', 'This permissions lets User delete unwanted Web Pages for the website.'),
(10, 'Web Menus', 'menus:create', 'This permissions lets User create Web Menus for the website.'),
(11, 'Web Menus', 'menus:update', 'This permissions lets User update Web Menus for the website.'),
(12, 'Web Menus', 'menus:delete', 'This permissions lets User delete unwanted Web Menus for the website.'),
(13, 'User Groups', 'user_group:view', 'This permissions lets User view User Groups.'),
(14, 'Treatment Sites', 'treatment_site:view', 'This permissions lets User view Treatment Sites.'),
(15, 'Web Pages', 'pages:view', 'This permissions lets User view Web Pages in the website.'),
(16, 'Web Menus', 'menus:view', 'This permissions lets User View Web Menus in the website.'),
(17, 'Admin Logs', 'logs:view', 'This permission lets User View Admin Logs.'),
(18, 'Users', 'user:create', 'This permissions lets User create other Users.'),
(19, 'Users', 'user:update', 'This permissions lets User update other Users.'),
(20, 'Users', 'user:delete', 'This permissions lets User delete other Users.'),
(21, 'Users', 'user:view', 'This permissions lets User view other Users.'),
(22, 'User Designations', 'user_designation:create', 'This permissions lets User create User Designation.'),
(23, 'User Designations', 'user_designation:update', 'This permissions lets User update User Designation.'),
(24, 'User Designations', 'user_designation:delete', 'This permissions lets User delete User Designations.'),
(25, 'User Designations', 'user_designation:view', 'This permissions lets User view other Designations.'),
(26, 'Patients', 'patient:create', 'This permissions lets User create Patients.'),
(27, 'Patients', 'patient:update', 'This permissions lets User update Patients.'),
(28, 'Patients', 'patient:delete', 'This permissions lets User delete Patients.'),
(29, 'Patients', 'patient:view', 'This permissions lets User view other Patients.'),
(30, 'Consultations', 'consultation:create', 'This permissions lets User create Consultations.'),
(31, 'Consultations', 'consultation:update', 'This permissions lets User update Consultations.'),
(32, 'Consultations', 'consultation:delete', 'This permissions lets User delete Consultations.'),
(33, 'Consultations', 'consultation:view', 'This permissions lets User view other Consultations.'),
(34, 'Product Categories', 'product_category:create', 'This permissions lets User create Product Categories.'),
(35, 'Product Categories', 'product_category:update', 'This permissions lets User update Product Categories.'),
(36, 'Product Categories', 'product_category:delete', 'This permissions lets User delete Product Categories.'),
(37, 'Product Categories', 'product_category:view', 'This permissions lets User view Product Categories.'),
(38, 'Products', 'product:create', 'This permissions lets User create Products.'),
(39, 'Products', 'product:update', 'This permissions lets User update Products.'),
(40, 'Products', 'product:delete', 'This permissions lets User delete Products.'),
(41, 'Products', 'product:view', 'This permissions lets User view Products.'),
(42, 'Inventory', 'inventory:update', 'This permissions lets User update Inventory.'),
(43, 'Inventory', 'inventory:view', 'This permissions lets User view Inventory.'),
(44, 'Sales', 'sale:create', 'This permissions lets User create Sales.'),
(45, 'Sales', 'sale:update', 'This permissions lets User update Sales.'),
(46, 'Sales', 'sale:delete', 'This permissions lets User delete Sales.'),
(47, 'Sales', 'sale:view', 'This permissions lets User view Sales.'),
(48, 'Support', 'support:create', 'This permissions lets User create Support Tickets.'),
(49, 'Support', 'support:update', 'This permissions lets User update Support Tickets.'),
(50, 'Support', 'support:delete', 'This permissions lets User delete Support Tickets.'),
(51, 'Support', 'support:view', 'This permissions lets User view Support Tickets.'),
(53, 'SEO Maker', 'seo_maker_settings:update', 'This permissions lets User update SEO Maker Settings.'),
(55, 'SEO Maker', 'seo_maker_settings:view', 'This permissions lets User view SEO Maker Settings.'),
(56, 'Application Settings', 'app_settings:update', 'This permissions lets User update Application Settings.'),
(57, 'Application Settings', 'app_settings:view', 'This permissions lets User view Application Settings.'),
(58, 'Invoices', 'invoice:create', 'This permissions lets User create new Invoices.'),
(59, 'Invoices', 'invoice:update', 'This permissions lets User update Invoices.'),
(60, 'Invoices', 'invoice:delete', 'This permissions lets User delete Invoices.'),
(61, 'Invoices', 'invoice:view', 'This permissions lets User view Invoices.'),
(62, 'Address States', 'address_state:create', 'This permissions lets User create new Address State.'),
(63, 'Address States', 'address_state:update', 'This permissions lets User update Address States.'),
(64, 'Address States', 'address_state:view', 'This permissions lets User view Address States.');
CREATE TABLE IF NOT EXISTS web_orders (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_number VARCHAR(32) NOT NULL UNIQUE,
 online_user_id INT NOT NULL,
 checkout_token CHAR(64) NOT NULL UNIQUE,
 delivery TEXT NOT NULL,
 subtotal DECIMAL(12,2) NOT NULL,
 tax DECIMAL(12,2) NOT NULL,
 total DECIMAL(12,2) NOT NULL,
 payment_method VARCHAR(20) NOT NULL,
 payment_status VARCHAR(20) NOT NULL DEFAULT 'unpaid',
 status VARCHAR(20) NOT NULL DEFAULT 'placed',
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX customer_orders (online_user_id,created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS web_order_items (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 order_id BIGINT UNSIGNED NOT NULL,
 product_id INT NOT NULL,
 product_name VARCHAR(100) NOT NULL,
 quantity INT NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL,
 line_total DECIMAL(12,2) NOT NULL,
 FOREIGN KEY (order_id) REFERENCES web_orders(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS web_order_stock (
 order_id BIGINT UNSIGNED NOT NULL,
 inventory_id INT NOT NULL,
 quantity INT NOT NULL,
 PRIMARY KEY(order_id,inventory_id),
 FOREIGN KEY(order_id) REFERENCES web_orders(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS admin_appearance (
 user_id INT NOT NULL PRIMARY KEY,
 theme VARCHAR(20) NOT NULL DEFAULT 'classic',
 accent CHAR(7) NOT NULL DEFAULT '#696cff',
 background_image VARCHAR(200) NOT NULL DEFAULT '',
 updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS admin_tasks (
 id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 title VARCHAR(150) NOT NULL,
 due_date DATE DEFAULT NULL,
 is_done TINYINT NOT NULL DEFAULT 0,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 INDEX tasks_owner(user_id,is_done,due_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

UPDATE address_states SET created_by=1,updated_by=1;
SET FOREIGN_KEY_CHECKS=1;
