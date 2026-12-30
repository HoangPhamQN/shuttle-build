/*
 Navicat Premium Dump SQL

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 90100 (9.1.0)
 Source Host           : localhost:3307
 Source Schema         : management_shuttle

 Target Server Type    : MySQL
 Target Server Version : 90100 (9.1.0)
 File Encoding         : 65001

 Date: 16/10/2026 13:01:14
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cells
-- ----------------------------
DROP TABLE IF EXISTS `cells`;
CREATE TABLE `cells`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `direction_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cell_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `qr_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `is_has_box` tinyint(1) NULL DEFAULT 0,
  `floor_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `col` int NOT NULL,
  `row` int NOT NULL,
  `is_block` tinyint NULL DEFAULT NULL,
  `pallet_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pallet_classification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `is_default_unload` tinyint NULL DEFAULT NULL,
  `imported_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_qr_floor`(`qr_code` ASC, `floor_id` ASC) USING BTREE,
  INDEX `cells_rackfloor_id_foreign`(`floor_id` ASC) USING BTREE,
  CONSTRAINT `cells_rackfloor_id_foreign` FOREIGN KEY (`floor_id`) REFERENCES `rack_floors` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2059 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for door_tags
-- ----------------------------
DROP TABLE IF EXISTS `door_tags`;
CREATE TABLE `door_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `door_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tag_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `bool_value` tinyint NULL DEFAULT NULL,
  `int_value` int NULL DEFAULT NULL,
  `float_value` float NULL DEFAULT NULL,
  `string_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `doortag_tag_id_UNIQUE`(`tag_id` ASC) USING BTREE,
  UNIQUE INDEX `doortag_door_action_tagtype_UNIQUE`(`door_id` ASC, `action` ASC, `tag_type` ASC) USING BTREE,
  CONSTRAINT `doortag_door_id_foreign` FOREIGN KEY (`door_id`) REFERENCES `doors` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `doortag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `plc_tags` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 339 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for doors
-- ----------------------------
DROP TABLE IF EXISTS `doors`;
CREATE TABLE `doors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `plc_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_door_name`(`name` ASC) USING BTREE,
  INDEX `doors_rackf_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `fk_doors_plc`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `doors_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_doors_plc` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 573 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for export_policies
-- ----------------------------
DROP TABLE IF EXISTS `export_policies`;
CREATE TABLE `export_policies`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `export_policy_name_UNIQUE`(`name` ASC) USING BTREE,
  UNIQUE INDEX `export_policy_code_UNIQUE`(`code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for folding_arm_tags
-- ----------------------------
DROP TABLE IF EXISTS `folding_arm_tags`;
CREATE TABLE `folding_arm_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `folding_arm_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tag_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `bool_value` tinyint NULL DEFAULT NULL,
  `int_value` int NULL DEFAULT NULL,
  `float_value` float NULL DEFAULT NULL,
  `string_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `fatag_tag_id_UNIQUE`(`tag_id` ASC) USING BTREE,
  UNIQUE INDEX `fatag_fa_action_tagtype_UNIQUE`(`folding_arm_id` ASC, `action` ASC, `tag_type` ASC) USING BTREE,
  CONSTRAINT `fatag_fa_id_foreign` FOREIGN KEY (`folding_arm_id`) REFERENCES `folding_arms` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fatag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `plc_tags` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 312 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for folding_arms
-- ----------------------------
DROP TABLE IF EXISTS `folding_arms`;
CREATE TABLE `folding_arms`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `plc_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_fa_name`(`name` ASC) USING BTREE,
  INDEX `fa_rackf_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `fk_fa_plc`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `fa_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_fa_plc` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 562 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for folding_bracket_tags
-- ----------------------------
DROP TABLE IF EXISTS `folding_bracket_tags`;
CREATE TABLE `folding_bracket_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `folding_bracket_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tag_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `bool_value` tinyint NULL DEFAULT NULL,
  `int_value` int NULL DEFAULT NULL,
  `float_value` float NULL DEFAULT NULL,
  `string_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `fbtag_tag_id_UNIQUE`(`tag_id` ASC) USING BTREE,
  UNIQUE INDEX `fbtag_fb_action_tagtype_UNIQUE`(`folding_bracket_id` ASC, `action` ASC, `tag_type` ASC) USING BTREE,
  CONSTRAINT `fbtag_fb_id_foreign` FOREIGN KEY (`folding_bracket_id`) REFERENCES `folding_brackets` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fbtag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `plc_tags` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 319 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for folding_brackets
-- ----------------------------
DROP TABLE IF EXISTS `folding_brackets`;
CREATE TABLE `folding_brackets`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `plc_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `bk_rackf_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `fk_bk_plc`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `bk_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bk_plc` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 560 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for import_policies
-- ----------------------------
DROP TABLE IF EXISTS `import_policies`;
CREATE TABLE `import_policies`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `import_policy_name_UNIQUE`(`name` ASC) USING BTREE,
  UNIQUE INDEX `import_policy_code_UNIQUE`(`code` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for lifter_cells
-- ----------------------------
DROP TABLE IF EXISTS `lifter_cells`;
CREATE TABLE `lifter_cells`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `lifter_id` int NOT NULL,
  `cell_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uniq_lifter_cell`(`lifter_id` ASC, `cell_id` ASC) USING BTREE,
  INDEX `liftercell_lifter_id_foreign`(`lifter_id` ASC) USING BTREE,
  INDEX `liftercell_cell_id_foreign`(`cell_id` ASC) USING BTREE,
  CONSTRAINT `liftercell_cell_id_foreign` FOREIGN KEY (`cell_id`) REFERENCES `cells` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `liftercell_lifter_id_foreign` FOREIGN KEY (`lifter_id`) REFERENCES `lifters` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 211 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for lifter_tags
-- ----------------------------
DROP TABLE IF EXISTS `lifter_tags`;
CREATE TABLE `lifter_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `lifter_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `floor_id` int NOT NULL,
  `tag_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `bool_value` tinyint NULL DEFAULT NULL,
  `int_value` int NULL DEFAULT NULL,
  `float_value` float NULL DEFAULT NULL,
  `string_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `equipment_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `liftertag_tag_id_UNIQUE`(`tag_id` ASC) USING BTREE,
  UNIQUE INDEX `liftertag_lifter_floor_tagtype_UNIQUE`(`lifter_id` ASC, `floor_id` ASC, `tag_type` ASC) USING BTREE,
  INDEX `liftertag_floor_id_foreign`(`floor_id` ASC) USING BTREE,
  CONSTRAINT `liftertag_floor_id_foreign` FOREIGN KEY (`floor_id`) REFERENCES `rack_floors` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `liftertag_lifter_id_foreign` FOREIGN KEY (`lifter_id`) REFERENCES `lifters` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `liftertag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `plc_tags` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 315 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for lifters
-- ----------------------------
DROP TABLE IF EXISTS `lifters`;
CREATE TABLE `lifters`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `current_cell_id` int NOT NULL,
  `is_import_lifter` tinyint NULL DEFAULT NULL,
  `is_export_lifter` tinyint NULL DEFAULT NULL,
  `plc_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uniq_current_cell_id`(`current_cell_id` ASC) USING BTREE,
  UNIQUE INDEX `uniq_lifter_rack_import`(`rack_id` ASC, `is_import_lifter` ASC) USING BTREE,
  UNIQUE INDEX `uniq_lifter_rack_export`(`rack_id` ASC, `is_export_lifter` ASC) USING BTREE,
  INDEX `lifters_rackf_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `fk_lifters_plc`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `fk_lifters_plc` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `lifters_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 560 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for pallet_import_signal
-- ----------------------------
DROP TABLE IF EXISTS `pallet_import_signal`;
CREATE TABLE `pallet_import_signal`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `rack_id` int NOT NULL,
  `action_cell_id` int NOT NULL,
  `pallet_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pallet_data` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `is_triggered` tinyint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_signal_rack_id`(`rack_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111306 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for plc_tags
-- ----------------------------
DROP TABLE IF EXISTS `plc_tags`;
CREATE TABLE `plc_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `data_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `plc_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `equipment_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_name`(`name` ASC) USING BTREE,
  UNIQUE INDEX `unique_plc_address`(`plc_id` ASC, `address` ASC) USING BTREE,
  INDEX `plctagplc_id_foreign`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `plctagplc_id_foreign` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 298 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for plcs
-- ----------------------------
DROP TABLE IF EXISTS `plcs`;
CREATE TABLE `plcs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `type` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `port` int NOT NULL,
  `rack` int NULL DEFAULT NULL,
  `slot` int NULL DEFAULT NULL,
  `rack_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `plc_ip_UNIQUE`(`ip` ASC) USING BTREE,
  INDEX `fk_plc_rack_id`(`rack_id` ASC) USING BTREE,
  CONSTRAINT `fk_plc_rack_id` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 282 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for rack_floors
-- ----------------------------
DROP TABLE IF EXISTS `rack_floors`;
CREATE TABLE `rack_floors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `import_policy_id` int NULL DEFAULT NULL,
  `export_policy_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `floor_order` int NOT NULL,
  `is_lifter_on` tinyint NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `rackfloors_rack_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `rackfloors_import_policy_id_foreign`(`import_policy_id` ASC) USING BTREE,
  INDEX `rackfloors_export_policy_id_foreign`(`export_policy_id` ASC) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE,
  CONSTRAINT `rackfloors_export_policy_id_foreign` FOREIGN KEY (`export_policy_id`) REFERENCES `export_policies` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `rackfloors_import_policy_id_foreign` FOREIGN KEY (`import_policy_id`) REFERENCES `import_policies` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `rackfloors_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 238 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for racks
-- ----------------------------
DROP TABLE IF EXISTS `racks`;
CREATE TABLE `racks`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `max_floor` int NOT NULL,
  `max_row` int NOT NULL,
  `max_col` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `code` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `import_policy` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `export_policy` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `rack_name_UNIQUE`(`name` ASC) USING BTREE,
  UNIQUE INDEX `code_UNIQUE`(`code` ASC) USING BTREE,
  CONSTRAINT `racks_chk_1` CHECK (`max_floor` between 1 and 10),
  CONSTRAINT `racks_chk_2` CHECK (`max_row` between 1 and 100),
  CONSTRAINT `racks_chk_3` CHECK (`max_col` between 1 and 100)
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES ('8a514165-409e-4142-b32b-d541cd37ab7d', 'user', 'This role is for normal user', '2025-08-14 08:49:43', '2025-08-14 09:18:03');
INSERT INTO `roles` VALUES ('e8abad1c-9d96-475b-802b-01a7bd1a6aa3', 'admin', 'This role is for admin user', '2025-08-14 09:48:10', NULL);
INSERT INTO `roles` VALUES ('ed2a2137-92da-403a-a3c5-b3c6a62e3e50', 'tester', 'This role is for tester user', '2026-10-14 10:46:46', NULL);

-- ----------------------------
-- Table structure for sensors
-- ----------------------------
DROP TABLE IF EXISTS `sensors`;
CREATE TABLE `sensors`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `plc_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `bool_value` tinyint(1) NOT NULL,
  `tag_id` int NOT NULL,
  `rack_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_tag_type`(`tag_id` ASC, `type` ASC) USING BTREE,
  INDEX `sensor_plc_id_foreign`(`plc_id` ASC) USING BTREE,
  INDEX `fk_sensors_rack`(`rack_id` ASC) USING BTREE,
  CONSTRAINT `fk_sensors_rack` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `sensor_plc_id_foreign` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for shuttles
-- ----------------------------
DROP TABLE IF EXISTS `shuttles`;
CREATE TABLE `shuttles`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `img_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `up_direct` int NOT NULL DEFAULT 1,
  `down_direct` int NOT NULL DEFAULT 3,
  `right_direct` int NOT NULL DEFAULT 2,
  `left_direct` int NOT NULL DEFAULT 4,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `current_floor_id` int NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `last_angle` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shuttle_code_UNIQUE`(`code` ASC) USING BTREE,
  UNIQUE INDEX `shuttle_ip_UNIQUE`(`ip` ASC) USING BTREE,
  INDEX `shuttles_rack_id_foreign`(`rack_id` ASC) USING BTREE,
  CONSTRAINT `shuttles_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 89 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for task_detail_executions
-- ----------------------------
DROP TABLE IF EXISTS `task_detail_executions`;
CREATE TABLE `task_detail_executions`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `task_detail_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `task_execution_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `started_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `ended_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `status` enum('running','completed','failed','canceled','finding') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `error_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `target_cell` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `start_cell` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `floor_name` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `floor_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_taskdetailexecution_started_at`(`started_at` ASC) USING BTREE,
  INDEX `taskdetailexecution_taskdetail_id_foreign`(`task_detail_id` ASC) USING BTREE,
  INDEX `taskdetailexecution_taskexecution_id_foreign`(`task_execution_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for task_details
-- ----------------------------
DROP TABLE IF EXISTS `task_details`;
CREATE TABLE `task_details`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `start_cell` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `end_cell` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `end_cell_id` int NULL DEFAULT NULL,
  `floor_id` int NULL DEFAULT NULL,
  `action` int NULL DEFAULT NULL,
  `task_order` int NULL DEFAULT NULL,
  `task_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint NULL DEFAULT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_selected` tinyint NULL DEFAULT 0,
  `equipment_id` int NULL DEFAULT NULL,
  `equipment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `metadata` json NULL,
  `is_locked` tinyint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_task_detail_created_at`(`created_at` ASC) USING BTREE,
  INDEX `taskdetail_task_id_foreign`(`task_id` ASC) USING BTREE,
  INDEX `taskdetail_end_cell_id_foreign`(`end_cell_id` ASC) USING BTREE,
  INDEX `taskdetail_floor_id_foreign`(`floor_id` ASC) USING BTREE,
  CONSTRAINT `taskdetail_end_cell_id_foreign` FOREIGN KEY (`end_cell_id`) REFERENCES `cells` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `taskdetail_floor_id_foreign` FOREIGN KEY (`floor_id`) REFERENCES `rack_floors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `taskdetail_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for task_executions
-- ----------------------------
DROP TABLE IF EXISTS `task_executions`;
CREATE TABLE `task_executions`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `task_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `started_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `ended_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `status` enum('running','completed','failed','canceled') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_taskexecution_started_at`(`started_at` ASC) USING BTREE,
  INDEX `taskexecution_task_id_foreign`(`task_id` ASC) USING BTREE,
  CONSTRAINT `taskexecution_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for tasks
-- ----------------------------
DROP TABLE IF EXISTS `tasks`;
CREATE TABLE `tasks`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `task_order` int NULL DEFAULT NULL,
  `shuttle_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `is_active` tinyint NULL DEFAULT NULL,
  `is_selected` tinyint NULL DEFAULT 0,
  `floor_id` int NULL DEFAULT NULL,
  `action_cell_id` int NULL DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `operation_mode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NULL DEFAULT NULL,
  `is_locked` tinyint NULL DEFAULT NULL,
  `workflow_id` int NULL DEFAULT NULL,
  `workflow_step` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_type_floor_cell`(`floor_id` ASC, `action_cell_id` ASC, `type` ASC) USING BTREE,
  INDEX `idx_task_created_at`(`created_at` ASC) USING BTREE,
  INDEX `task_shuttle_id_foreign`(`shuttle_id` ASC) USING BTREE,
  INDEX `fk_task_action_cell`(`action_cell_id` ASC) USING BTREE,
  INDEX `fk_task_rack`(`rack_id` ASC) USING BTREE,
  INDEX `idx_tasks_workflow`(`workflow_id` ASC, `workflow_step` ASC) USING BTREE,
  CONSTRAINT `fk_task_action_cell` FOREIGN KEY (`action_cell_id`) REFERENCES `cells` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_task_floor` FOREIGN KEY (`floor_id`) REFERENCES `rack_floors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_task_rack` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_tasks_workflow` FOREIGN KEY (`workflow_id`) REFERENCES `workflows` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `task_shuttle_id_foreign` FOREIGN KEY (`shuttle_id`) REFERENCES `shuttles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for turn_table_tags
-- ----------------------------
DROP TABLE IF EXISTS `turn_table_tags`;
CREATE TABLE `turn_table_tags`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `turn_table_id` int NOT NULL,
  `tag_id` int NOT NULL,
  `angle` int NOT NULL,
  `tag_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `bool_value` tinyint NULL DEFAULT NULL,
  `int_value` int NULL DEFAULT NULL,
  `float_value` float NULL DEFAULT NULL,
  `string_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `turntable_tag_id_UNIQUE`(`tag_id` ASC) USING BTREE,
  UNIQUE INDEX `turntable_tag_turn_table_angle_tagtype_UNIQUE`(`turn_table_id` ASC, `angle` ASC, `tag_type` ASC) USING BTREE,
  CONSTRAINT `turntable_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `plc_tags` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `turntable_turn_table_id_foreign` FOREIGN KEY (`turn_table_id`) REFERENCES `turn_tables` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 323 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for turn_tables
-- ----------------------------
DROP TABLE IF EXISTS `turn_tables`;
CREATE TABLE `turn_tables`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `updated_by` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `plc_id` int NULL DEFAULT NULL,
  `cell_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_turn_table_name`(`name` ASC) USING BTREE,
  UNIQUE INDEX `unique_turn_table_cell_id`(`cell_id` ASC) USING BTREE,
  INDEX `turn_tables_rackf_id_foreign`(`rack_id` ASC) USING BTREE,
  INDEX `fk_turn_tables_plc`(`plc_id` ASC) USING BTREE,
  CONSTRAINT `fk_turn_table_cell_id` FOREIGN KEY (`cell_id`) REFERENCES `cells` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_turn_tables_plc` FOREIGN KEY (`plc_id`) REFERENCES `plcs` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `turn_tables_rack_id_foreign` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 573 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_roles
-- ----------------------------
DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `userrole_user_id_foreign`(`user_id` ASC) USING BTREE,
  INDEX `userrole_role_id_foreign`(`role_id` ASC) USING BTREE,
  CONSTRAINT `userrole_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `userrole_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 56 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_roles
-- ----------------------------
INSERT INTO `user_roles` VALUES (2, '39bee044-e394-48f6-823f-c13362908df4', 'e8abad1c-9d96-475b-802b-01a7bd1a6aa3', '2025-08-15 08:27:07');
INSERT INTO `user_roles` VALUES (51, 'a930b53e-1f74-4b96-b3e0-900329535c1b', '8a514165-409e-4142-b32b-d541cd37ab7d', '2026-03-18 12:12:37');
INSERT INTO `user_roles` VALUES (52, 'f5f84e65-ec35-4e70-a156-06edfd5f6d0a', 'ed2a2137-92da-403a-a3c5-b3c6a62e3e50', '2026-10-14 13:26:29');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `img_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_name_UNIQUE`(`user_name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('39bee044-e394-48f6-823f-c13362908df4', 'admin', '$2b$10$h6Uz9GoTJjTCRJfi6nkUaehk/csF9nfPXWPNHpIPAF3Ou4cgrTvv2', 1, '2025-08-14 09:48:07', '2026-10-16 09:43:38', '6bb52448cc0eebc2fdb72fd9226f70a4-1792118618910.jpg', 'nguyenphucdangkhoa12@thaco.com.vn', '12345678');
INSERT INTO `users` VALUES ('a930b53e-1f74-4b96-b3e0-900329535c1b', 'user', '$2b$10$lsx937jGxYILyqUAfO6EXu4M1RGikc2.0rTqBa/K6QccJBdXmdmDy', 1, '2026-03-18 12:12:37', NULL, NULL, NULL, NULL);
INSERT INTO `users` VALUES ('f5f84e65-ec35-4e70-a156-06edfd5f6d0a', 'tester', '$2b$10$VneAZNpALjBxqOB/xiWwruXTg/TnG0avBjwMv2bLtTRhnAdC0Q0RW', 1, '2026-10-14 13:26:29', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_sync_error
-- ----------------------------
DROP TABLE IF EXISTS `wcs_sync_error`;
CREATE TABLE `wcs_sync_error`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `work_flow_detail_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `err_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for plc_tracking_configs
-- ----------------------------
DROP TABLE IF EXISTS `plc_tracking_configs`;
CREATE TABLE `plc_tracking_configs`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `warehouse_id` int NOT NULL COMMENT 'ID kho (Shuttle warehouse)',
  `plc_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'IP của PLC',
  `plc_port` int NOT NULL DEFAULT 102 COMMENT 'Port Siemens S7 (102)',
  `plc_rack` int NOT NULL DEFAULT 0 COMMENT 'Rack phần cứng PLC',
  `plc_slot` int NOT NULL DEFAULT 1 COMMENT 'Slot phần cứng CPU PLC',
  `tag_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Key biến JS (vd: signal_import_s1)',
  `tag_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Địa chỉ PLC (vd: DB1,X2.0)',
  `tag_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'signal_import, pallet_data, pallet_id, confirm_has_pallet',
  `rack_id` int NULL DEFAULT NULL COMMENT 'ID rack kệ kho trong hệ thống Shuttle',
  `cell_id` int NULL DEFAULT NULL COMMENT 'ID cell ô kho trong hệ thống Shuttle',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Mô tả mục đích của tag',
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_plc_tag`(`tag_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for workflows
-- ----------------------------
DROP TABLE IF EXISTS `workflows`;
CREATE TABLE `workflows`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `rack_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_workflows_rack`(`rack_id` ASC) USING BTREE,
  CONSTRAINT `fk_workflows_rack` FOREIGN KEY (`rack_id`) REFERENCES `racks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for emg_histories
-- ----------------------------
DROP TABLE IF EXISTS `emg_histories`;
CREATE TABLE `emg_histories`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `shuttle_id` int NOT NULL,
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `type` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_emg_histories_shuttle_id`(`shuttle_id` ASC) USING BTREE,
  INDEX `idx_emg_histories_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_emg_histories_created_at`(`created_at` ASC) USING BTREE,
  CONSTRAINT `fk_emg_histories_shuttle` FOREIGN KEY (`shuttle_id`) REFERENCES `shuttles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_emg_histories_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

SET FOREIGN_KEY_CHECKS = 1;
