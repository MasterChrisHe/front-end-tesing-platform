/*
Navicat MySQL Data Transfer

Source Server         : 192.168.1.111
Source Server Version : 50741
Source Host           : 192.168.1.111:3306
Source Database       : platfrom_web

Target Server Type    : MYSQL
Target Server Version : 50741
File Encoding         : 65001

Date: 2025-06-06 21:22:11
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_app_application
-- ----------------------------
DROP TABLE IF EXISTS `t_app_application`;
CREATE TABLE `t_app_application` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `ref_name` varchar(255) DEFAULT NULL,
  `app_type` varchar(255) DEFAULT NULL,
  `app_appPackage` varchar(255) DEFAULT NULL,
  `app_appActivity` varchar(255) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `is_enabled` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_app_application
-- ----------------------------
INSERT INTO `t_app_application` VALUES ('153', '5', '读书屋应用1.0', 'dushuwu1', 'Android', 'com.zhao.myreader', 'com.zhao.myreader.ui.home.MainActivity', '/app\\dushuwu-20240330.apk', '1', '2024-08-20 21:35:37');
INSERT INTO `t_app_application` VALUES ('154', '5', '读书屋应用2.0', 'dushuwu2', 'Android', 'com.zhao.myreader', 'com.zhao.myreader.ui.home.MainActivity', '/app\\dushuwu-20240330.apk', '1', '2024-08-20 21:35:37');
INSERT INTO `t_app_application` VALUES ('160', '6', '42', '24242', 'IOS', '42423', '2442', '', '1', '2024-08-29 19:42:13');

-- ----------------------------
-- Table structure for t_app_collection_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_app_collection_detail`;
CREATE TABLE `t_app_collection_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `collection_info_id` int(255) DEFAULT NULL COMMENT '测试集合ID',
  `app_info_id` int(255) DEFAULT NULL COMMENT '测试用例ID',
  `ddt_param_data` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试用例DDT数据',
  `run_order` int(255) DEFAULT NULL COMMENT '执行顺序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=132 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_collection_detail
-- ----------------------------
INSERT INTO `t_app_collection_detail` VALUES ('1', '57', '59', '[[{\"key\":\"desc\",\"value\":\"测试数据-1\"},{\"key\":\"text\",\"value\":\"风水小天师\"}],[{\"key\":\"desc\",\"value\":\"测试数据-2\"},{\"key\":\"text\",\"value\":\"沙落江南\"}]]', '1', '2024-09-11 14:33:02');
INSERT INTO `t_app_collection_detail` VALUES ('130', '58', '59', '[[{\"key\":\"desc\",\"value\":\"测试数据-1\"},{\"key\":\"text\",\"value\":\"风水小天师\"}],[{\"key\":\"desc\",\"value\":\"测试数据-2\"},{\"key\":\"text\",\"value\":\"沙落江南\"}]]', '1', '2024-09-12 19:20:34');
INSERT INTO `t_app_collection_detail` VALUES ('131', '58', '59', '[]', '2', '2024-09-12 19:20:34');

-- ----------------------------
-- Table structure for t_app_collection_info
-- ----------------------------
DROP TABLE IF EXISTS `t_app_collection_info`;
CREATE TABLE `t_app_collection_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '测试集合ID',
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `collection_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合名称',
  `collection_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合描述',
  `collection_env` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合全局变量',
  `devices_id` int(11) DEFAULT NULL COMMENT '设备ID',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_collection_info
-- ----------------------------
INSERT INTO `t_app_collection_info` VALUES ('57', '5', '测试计划', '测试计划描述', '[{\"key\":\"hami\",\"value\":\"1111\"}]', '13', '2024-09-10 22:44:38');

-- ----------------------------
-- Table structure for t_app_database
-- ----------------------------
DROP TABLE IF EXISTS `t_app_database`;
CREATE TABLE `t_app_database` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `ref_name` varchar(255) DEFAULT NULL,
  `db_type` varchar(255) DEFAULT NULL,
  `db_info` varchar(255) DEFAULT NULL,
  `is_enabled` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=134 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_app_database
-- ----------------------------
INSERT INTO `t_app_database` VALUES ('130', '4', '11', '11', 'Oracle', '222', '1', '2024-08-29 14:59:34');
INSERT INTO `t_app_database` VALUES ('131', '4', '', '', '', '', '1', '2024-08-29 15:00:52');
INSERT INTO `t_app_database` VALUES ('133', '5', '读书屋数据库', 'mysql001', 'Mysql', '{         \"host\": \"120.25.127.201\",         \"port\": 3306,         \"username\": \"web_test\",         \"password\": \"Aa9999!\",         \"database\": \"novel-plus\"     }', '1', '2024-09-12 16:08:54');

-- ----------------------------
-- Table structure for t_app_devices
-- ----------------------------
DROP TABLE IF EXISTS `t_app_devices`;
CREATE TABLE `t_app_devices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `enName` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `devices_type` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `devices_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `devices_state` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `remote_host` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `remote_port` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `remote_path` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `desired_capabilities` text COLLATE utf8_bin,
  `create_time` date DEFAULT NULL,
  `is_enabled` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_devices
-- ----------------------------
INSERT INTO `t_app_devices` VALUES ('13', '本机设备-emulator-5554', 'emulator-5554', 'Android', '', '1', '5', '127.0.0.1', '4723', '/', 0x5B7B226E616D65223A22706C6174666F726D4E616D65222C22706C616365686F6C646572223A22416E64726F6964227D2C7B226E616D65223A22706C6174666F726D56657273696F6E222C22706C616365686F6C646572223A2239227D2C7B226E616D65223A2275646964222C22706C616365686F6C646572223A22656D756C61746F722D35353534227D2C7B226E616D65223A226175746F6D6174696F6E4E616D65222C22706C616365686F6C646572223A2255494175746F6D61746F7232227D2C7B226E616D65223A22736B6970536572766572496E7374616C6C6174696F6E222C22706C616365686F6C646572223A2266616C7365227D2C7B226E616D65223A226E6577436F6D6D616E6454696D656F7574222C22706C616365686F6C646572223A2236303030227D5D, '2024-08-20', 'true');
INSERT INTO `t_app_devices` VALUES ('14', '本机设备-emulator-5556', '本机设备', 'Android', null, '1', '5', '127.0.0.1', '4723', '/', 0x5B7B226E616D65223A22706C6174666F726D4E616D65222C22706C616365686F6C646572223A22416E64726F6964227D2C7B226E616D65223A22706C6174666F726D56657273696F6E222C22706C616365686F6C646572223A2239227D2C7B226E616D65223A226175746F6D6174696F6E4E616D65222C22706C616365686F6C646572223A2255494175746F6D61746F7232227D2C7B226E616D65223A2275646964222C22706C616365686F6C646572223A22656D756C61746F722D35353536227D2C7B226E616D65223A226E6577436F6D6D616E6454696D656F7574222C22706C616365686F6C646572223A2236303030227D5D, '2024-08-20', 'true');
INSERT INTO `t_app_devices` VALUES ('19', '真机设备-ba08213e', 'ba08213e', 'Android', '', '1', '5', '127.0.0.1', '4723', '/', 0x5B7B226E616D65223A22706C6174666F726D4E616D65222C22706C616365686F6C646572223A22416E64726F6964227D2C7B226E616D65223A22706C6174666F726D56657273696F6E222C22706C616365686F6C646572223A2236227D2C7B226E616D65223A226175746F6D6174696F6E4E616D65222C22706C616365686F6C646572223A2255494175746F6D61746F7232227D2C7B226E616D65223A22736B6970536572766572496E7374616C6C6174696F6E222C22706C616365686F6C646572223A2266616C7365227D2C7B226E616D65223A2275646964222C22706C616365686F6C646572223A226261303832313365227D2C7B226E616D65223A226E6577436F6D6D616E6454696D656F7574222C22706C616365686F6C646572223A2236303030227D5D, '2024-08-27', 'true');
INSERT INTO `t_app_devices` VALUES ('22', '58同城-本机设备-emulator-5554', 'emulator-5554', 'Android', '', '1', '8', '192.168.1.5', '4723', '/', 0x5B7B226E616D65223A22706C6174666F726D4E616D65222C22706C616365686F6C646572223A22416E64726F6964227D2C7B226E616D65223A22706C6174666F726D56657273696F6E222C22706C616365686F6C646572223A2239227D2C7B226E616D65223A2275646964222C22706C616365686F6C646572223A22656D756C61746F722D35353534227D2C7B226E616D65223A226175746F6D6174696F6E4E616D65222C22706C616365686F6C646572223A2255494175746F6D61746F7232227D2C7B226E616D65223A22736B6970536572766572496E7374616C6C6174696F6E222C22706C616365686F6C646572223A2266616C7365227D2C7B226E616D65223A226E6577436F6D6D616E6454696D656F7574222C22706C616365686F6C646572223A2236303030227D5D, '2024-08-20', 'true');

-- ----------------------------
-- Table structure for t_app_ele
-- ----------------------------
DROP TABLE IF EXISTS `t_app_ele`;
CREATE TABLE `t_app_ele` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '元素ID',
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素名称',
  `project_id` int(11) DEFAULT NULL COMMENT '项目ID',
  `page_id` int(11) DEFAULT NULL COMMENT '页面ID',
  `location_method_id` int(11) DEFAULT NULL COMMENT '定位方式ID',
  `ele_location_exp` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素表达式',
  `ele_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_ele
-- ----------------------------
INSERT INTO `t_app_ele` VALUES ('16', '搜索按钮', '5', '8', '1', 'com.zhao.myreader:id/et_search_key', '', '2024-09-12 22:18:58');

-- ----------------------------
-- Table structure for t_app_ele_location
-- ----------------------------
DROP TABLE IF EXISTS `t_app_ele_location`;
CREATE TABLE `t_app_ele_location` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `location_method_name` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  `location_method_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_ele_location
-- ----------------------------
INSERT INTO `t_app_ele_location` VALUES ('1', 'id', '通过ID进行定位', '2024-01-11 21:58:23');
INSERT INTO `t_app_ele_location` VALUES ('2', 'xpath', '通过XPATH进行定位', '2024-01-11 21:58:29');
INSERT INTO `t_app_ele_location` VALUES ('3', 'link text', '通过链接的文本来定位', '2024-01-11 21:58:27');
INSERT INTO `t_app_ele_location` VALUES ('4', 'partial link text', '通过链接的部分文本来定位', '2024-01-11 21:58:31');
INSERT INTO `t_app_ele_location` VALUES ('5', 'name', '通过元素的name来定位', '2024-01-11 21:58:34');
INSERT INTO `t_app_ele_location` VALUES ('6', 'tag name', '通过标签名来定位元素，比如链接的标签<a></a>', '2024-01-11 21:58:36');
INSERT INTO `t_app_ele_location` VALUES ('7', 'class name', '通过元素的class属性来定位', '2024-01-11 21:58:39');
INSERT INTO `t_app_ele_location` VALUES ('8', 'css selector', '通过css选择器来定位元素', '2024-01-11 21:58:41');

-- ----------------------------
-- Table structure for t_app_history
-- ----------------------------
DROP TABLE IF EXISTS `t_app_history`;
CREATE TABLE `t_app_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `collection_info_id` int(11) DEFAULT NULL COMMENT '测试集合ID',
  `history_desc` varchar(255) DEFAULT NULL COMMENT '运行记录简述',
  `history_detail` varchar(255) DEFAULT NULL COMMENT '运行详细记录',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_app_history
-- ----------------------------
INSERT INTO `t_app_history` VALUES ('102', '57', ' 3 failed, 3 warnings in 6.50s ', '4f50fc8c-a997-46d1-b06f-fd81654942eb', '2024-09-11 21:49:09');
INSERT INTO `t_app_history` VALUES ('103', '57', ' 3 failed, 3 warnings in 26.32s ', '9b9ed28d-c54c-4f2a-b9b6-36635a7f78a5', '2024-09-11 21:53:17');
INSERT INTO `t_app_history` VALUES ('104', '57', ' 1 failed, 2 passed, 9 warnings in 82.91s (0:01:22) ', '40c5c09b-4325-4d12-b38e-8913da0740c9', '2024-09-11 22:01:24');
INSERT INTO `t_app_history` VALUES ('105', '57', ' 2 failed, 1 passed, 9 warnings in 84.52s (0:01:24) ', '6812852c-5d20-4b8f-8a3a-5871930edf3d', '2024-09-12 14:26:50');
INSERT INTO `t_app_history` VALUES ('106', '57', ' 3 failed, 12 warnings in 140.07s (0:02:20) ', 'b366e1e1-60d7-40b9-b45d-adfd6e157a4b', '2024-09-12 20:52:24');
INSERT INTO `t_app_history` VALUES ('107', '57', ' 2 failed, 1 passed, 9 warnings in 78.59s (0:01:18) ', '329a4afd-9aa8-4998-b0df-c5d0046f77dc', '2024-09-13 16:02:28');

-- ----------------------------
-- Table structure for t_app_info
-- ----------------------------
DROP TABLE IF EXISTS `t_app_info`;
CREATE TABLE `t_app_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'APP用例编号',
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `case_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '用例名称',
  `case_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '用例描述',
  `param_data` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '调试变量',
  `pre_request` text COLLATE utf8_bin COMMENT '执行前事件',
  `post_request` text COLLATE utf8_bin COMMENT '执行后事件',
  `is_pre` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '是否前置用例',
  `debug_info` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '调试信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_info
-- ----------------------------
INSERT INTO `t_app_info` VALUES ('59', '5', '读书屋 - 搜索测试用例', '用例搜索的测试用例', '[{\"key\":\"text\",\"value\":\"风水小天师\"}]', 0x31313131, 0x323232, '1', null, '2024-09-09 20:48:58');
INSERT INTO `t_app_info` VALUES ('62', '8', '58- 搜索测试用例', '', '[]', '', '', '0', null, '2024-09-18 14:28:52');
INSERT INTO `t_app_info` VALUES ('63', '8', '58 - 登录测试用例', '', '[]', '', '', '0', null, '2024-09-18 14:33:25');
INSERT INTO `t_app_info` VALUES ('64', '8', '58 - 进入到评论位置', '', '[]', '', '', '0', null, '2024-09-18 14:38:20');

-- ----------------------------
-- Table structure for t_app_info_pre
-- ----------------------------
DROP TABLE IF EXISTS `t_app_info_pre`;
CREATE TABLE `t_app_info_pre` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_info_id` int(11) DEFAULT NULL,
  `pre_info_id` int(11) DEFAULT NULL,
  `run_order` int(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_info_pre
-- ----------------------------

-- ----------------------------
-- Table structure for t_app_info_step
-- ----------------------------
DROP TABLE IF EXISTS `t_app_info_step`;
CREATE TABLE `t_app_info_step` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '步骤编号',
  `app_info_id` int(11) DEFAULT NULL COMMENT '用例信息ID',
  `key_word_id` int(11) DEFAULT NULL COMMENT '关键字ID',
  `step_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '步骤描述',
  `ref_variable` text COLLATE utf8_bin COMMENT '引用数据',
  `run_order` int(255) DEFAULT NULL COMMENT '运行顺序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=133 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_info_step
-- ----------------------------
INSERT INTO `t_app_info_step` VALUES ('98', '59', '54', '打开对应的应用', 0x7B22E5BA94E794A8E58C85E5908D223A22636F6D2E7A68616F2E6D79726561646572222C22E6B4BBE58AA8E9A1B5E99DA2223A22636F6D2E7A68616F2E6D797265616465722E75692E686F6D652E4D61696E4163746976697479227D, '1', '2024-09-09 22:41:41');
INSERT INTO `t_app_info_step` VALUES ('99', '59', '56', '点击搜索图标', 0x7B22E695B0E68DAEE58685E5AEB9223A2237222C22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E7A68616F2E6D797265616465723A69642F69765F736561726368227D, '2', '2024-09-09 22:43:39');
INSERT INTO `t_app_info_step` VALUES ('102', '59', '64', '输入搜索关键字', 0x7B22E695B0E68DAEE58685E5AEB9223A227B7B746578747D7D222C225FE9A1B5E99DA2E58583E7B4A0223A5B382C31365D7D, '3', '2024-09-10 21:28:20');
INSERT INTO `t_app_info_step` VALUES ('103', '59', '56', '点击确定按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E7A68616F2E6D797265616465723A69642F74765F7365617263685F636F6E666F726D227D, '4', '2024-09-10 21:28:52');
INSERT INTO `t_app_info_step` VALUES ('104', '59', '57', '等待一下', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '5', '2024-09-10 21:29:23');
INSERT INTO `t_app_info_step` VALUES ('105', '59', '58', '断言对应的标题', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E7A68616F2E6D797265616465723A69642F74765F626F6F6B5F6E616D65222C22E69C9FE69C9BE695B0E68DAE223A227B7B746578747D7D227D, '6', '2024-09-12 14:23:13');
INSERT INTO `t_app_info_step` VALUES ('106', '59', '62', '获取数据库的数据', 0x7B2253514C223A2253454C454354202A2046524F4D2060626F6F6B6020574845524520626F6F6B5F6E616D65203D205C227B7B746578747D7D5C22222C22E5BC95E794A8E58F98E9878F223A22626F6F6B5F6E616D65222C225FE695B0E68DAEE5BA93223A226D7973716C303031227D, '7', '2024-09-12 16:19:59');
INSERT INTO `t_app_info_step` VALUES ('107', '59', '58', '断言数据是否和数据库的数据一致', 0x7B22E695B0E68DAEE5BA93223A227B7B626F6F6B5F6E616D655F317D7D222C22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E7A68616F2E6D797265616465723A69642F74765F626F6F6B5F6E616D65222C22E69C9FE69C9BE695B0E68DAE223A227B7B626F6F6B5F6E616D655F317D7D227D, '8', '2024-09-12 16:20:58');
INSERT INTO `t_app_info_step` VALUES ('108', '61', '64', '输入内容', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B382C31365D2C22E695B0E68DAEE58685E5AEB9223A2233343233343233227D, '1', '2024-09-12 22:37:20');
INSERT INTO `t_app_info_step` VALUES ('109', '62', '54', '打开对应的应用', 0x7B22E5BA94E794A8E58C85E5908D223A22636F6D2E77756261222C22E6B4BBE58AA8E9A1B5E99DA2223A22636F6D2E777562612E686F6D652E61637469766974792E486F6D654163746976697479227D, '1', '2024-09-18 14:29:22');
INSERT INTO `t_app_info_step` VALUES ('110', '62', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2237227D, '2', '2024-09-18 14:29:48');
INSERT INTO `t_app_info_step` VALUES ('111', '62', '56', '点击输入框按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F74765F686F6D655F7365617263685F6D6172717565655F76696577227D, '3', '2024-09-18 14:30:13');
INSERT INTO `t_app_info_step` VALUES ('112', '62', '55', '输入搜索关键字', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F7365617263686572496E7075744564697454657874222C22E695B0E68DAEE58685E5AEB9223A22E8B1AAE5AE85227D, '4', '2024-09-18 14:30:54');
INSERT INTO `t_app_info_step` VALUES ('113', '62', '56', '点击确定按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F7365617263685F646F227D, '5', '2024-09-18 14:31:22');
INSERT INTO `t_app_info_step` VALUES ('114', '62', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2237227D, '6', '2024-09-18 14:32:21');
INSERT INTO `t_app_info_step` VALUES ('115', '63', '54', '打开对应的应用', 0x7B22E5BA94E794A8E58C85E5908D223A22636F6D2E77756261222C22E6B4BBE58AA8E9A1B5E99DA2223A22636F6D2E777562612E686F6D652E61637469766974792E486F6D654163746976697479227D, '1', '2024-09-18 14:33:26');
INSERT INTO `t_app_info_step` VALUES ('116', '63', '56', '点击登录按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F74765F6C6F67696E5F6775696465227D, '2', '2024-09-18 14:33:50');
INSERT INTO `t_app_info_step` VALUES ('117', '63', '56', '点击登录按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6163636F756E744C6F67696E227D, '3', '2024-09-18 14:34:04');
INSERT INTO `t_app_info_step` VALUES ('118', '63', '56', '点击登录按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6C6F67696E5F757365726E616D65227D, '4', '2024-09-18 14:34:19');
INSERT INTO `t_app_info_step` VALUES ('119', '63', '55', '输入-用户名', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6C6F67696E5F757365726E616D65222C22E695B0E68DAEE58685E5AEB9223A2279756C6973615F737963227D, '5', '2024-09-18 14:35:01');
INSERT INTO `t_app_info_step` VALUES ('120', '63', '56', '点击密码文本框', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6C6F67696E5F70617373776F7264227D, '6', '2024-09-18 14:35:31');
INSERT INTO `t_app_info_step` VALUES ('121', '63', '55', '输入-密码', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6C6F67696E5F70617373776F7264222C22E695B0E68DAEE58685E5AEB9223A226173643132332E2E2E227D, '7', '2024-09-18 14:35:54');
INSERT INTO `t_app_info_step` VALUES ('122', '63', '56', '点击登录按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F6C6F67696E5F6C6F67696E5F627574746F6E227D, '8', '2024-09-18 14:36:40');
INSERT INTO `t_app_info_step` VALUES ('123', '63', '56', '点击同意按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F636F6E6669726D227D, '9', '2024-09-18 14:36:54');
INSERT INTO `t_app_info_step` VALUES ('124', '63', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '10', '2024-09-18 14:37:13');
INSERT INTO `t_app_info_step` VALUES ('125', '63', '58', '断言标题是否包含关键字', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22636F6D2E777562613A69642F7469746C65222C22E69C9FE69C9BE695B0E68DAE223A22E5AE89E585A8E8AEA4E8AF81227D, '11', '2024-09-18 14:37:41');
INSERT INTO `t_app_info_step` VALUES ('126', '64', '54', '打开对应的应用', 0x7B22E5BA94E794A8E58C85E5908D223A22636F6D2E77756261222C22E6B4BBE58AA8E9A1B5E99DA2223A22636F6D2E777562612E686F6D652E61637469766974792E486F6D654163746976697479227D, '1', '2024-09-18 14:38:43');
INSERT INTO `t_app_info_step` VALUES ('127', '64', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A223130227D, '2', '2024-09-18 14:39:04');
INSERT INTO `t_app_info_step` VALUES ('128', '64', '56', '点击【发现】按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A22636C617373206E616D65222C22E79BAEE6A087E5AFB9E8B1A1223A22616E64726F69642E7769646765742E52656C61746976654C61796F7574222C22494E444558223A223133227D, '3', '2024-09-18 14:39:33');
INSERT INTO `t_app_info_step` VALUES ('129', '64', '56', '点击【关注】按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A227870617468222C22E79BAEE6A087E5AFB9E8B1A1223A222F2F2A5B40746578743D5C22E585B3E6B3A85C225D227D, '4', '2024-09-18 14:40:53');
INSERT INTO `t_app_info_step` VALUES ('130', '64', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A223130227D, '5', '2024-09-18 14:41:10');
INSERT INTO `t_app_info_step` VALUES ('131', '64', '65', '滑动一下', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A227870617468222C22E79BAEE6A087E5AFB9E8B1A1223A222F2F2A5B40746578743D5C22E585B3E6B3A85C225D222C22E6BB91E58AA8E696B9E59091223A227570222C22E6BB91E58AA8E5838FE7B4A0223A2231303030227D, '6', '2024-09-18 14:44:43');
INSERT INTO `t_app_info_step` VALUES ('132', '64', '57', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '7', '2024-09-18 14:44:55');

-- ----------------------------
-- Table structure for t_app_keyword
-- ----------------------------
DROP TABLE IF EXISTS `t_app_keyword`;
CREATE TABLE `t_app_keyword` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '关键字编号',
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '关键字名称',
  `keyword_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '关键字描述',
  `operation_type_id` int(11) DEFAULT NULL COMMENT '操作类型ID',
  `keyword_fun_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '方法名',
  `is_enabled` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '方法体',
  `keyword_value` text COLLATE utf8_bin COMMENT '是否启动',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_keyword
-- ----------------------------
INSERT INTO `t_app_keyword` VALUES ('54', '打开应用', '[{\"name\":\"应用包名\",\"placeholder\":\"请输入应用包名\"},{\"name\":\"活动页面\",\"placeholder\":\"请输入应用需要打开的活动页面\"}]', '1', 'open_app', 'true', '', '2024-08-24 17:30:33');
INSERT INTO `t_app_keyword` VALUES ('55', '输入内容', '[{\"name\":\"定位方式\",\"placeholder\":\"请输入定位方式\"},{\"name\":\"目标对象\",\"placeholder\":\"请输入需要定位的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"请输入数据内容\"}]', '2', 'input_context', 'true', '', '2024-08-24 17:31:51');
INSERT INTO `t_app_keyword` VALUES ('56', '点击元素', '[{\"name\":\"定位方式\",\"placeholder\":\"请输入定位方式\"},{\"name\":\"目标对象\",\"placeholder\":\"请输入需要定位的元素值\"},{\"name\":\"INDEX\",\"placeholder\":\"需要点击的下标，默认第一个\"}]', '2', 'option_click', 'true', '', '2024-08-24 17:32:38');
INSERT INTO `t_app_keyword` VALUES ('57', '强制等待', '[{\"name\":\"数据内容\",\"placeholder\":\"请输入需要等待的时间（秒）\"}]', '4', 'wait_sleep', 'true', '', '2024-08-24 17:33:13');
INSERT INTO `t_app_keyword` VALUES ('58', '文本断言-相等', '[{\"name\":\"定位方式\",\"placeholder\":\"请输入定位方式\"},{\"name\":\"目标对象\",\"placeholder\":\"请输入需要定位的元素\"},{\"name\":\"期望数据\",\"placeholder\":\"请输入你期望数据\"}]', '3', 'assert_text_eql', 'true', '', '2024-08-24 17:34:49');
INSERT INTO `t_app_keyword` VALUES ('62', '数据库提取', '[{\"name\":\"SQL\",\"placeholder\":\"输入你需要填写的SQL\"},{\"name\":\"引用变量\",\"placeholder\":\"引用的字段和SQL字段名一一对应\"},{\"name\":\"_数据库\",\"placeholder\":\"请选择需要操作的数据库\"}]', '5', 'mysql_query', 'true', 0x66726F6D2061707072756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A696D706F72742070796D7973716C0A66726F6D2070796D7973716C20696D706F727420637572736F72730A0A0A636C617373206D7973716C5F71756572793A0A20202020646566205F5F696E69745F5F2873656C662C20647269766572293A0A202020202020202073656C662E647269766572203D206472697665720A0A20202020646566206D7973716C5F71756572792873656C662C202A2A6B7761726773293A0A20202020202020202320544F444F20312E20E4BB8E636F6E746578742E79616D6C20E88EB7E58F96E5AFB9E5BA94E695B0E68DAEE5BA93E695B0E68DAE0A202020202020202064625F636F6E666967203D20675F636F6E7465787428292E6765745F6469637428225F646174616261736522295B6B77617267735B225FE695B0E68DAEE5BA93225D5D0A0A20202020202020202320544F444F20322E20E8BF9BE8A18CE695B0E68DAEE79A84E8A7A3E69E900A2020202020202020636F6E666967203D207B0A20202020202020202020202022686F7374223A2064625F636F6E6669675B27686F7374275D2C0A2020202020202020202020202275736572223A2064625F636F6E6669675B27757365726E616D65275D2C0A2020202020202020202020202270617373776F7264223A2064625F636F6E6669675B2770617373776F7264275D2C0A20202020202020202020202022706F7274223A2064625F636F6E6669675B27706F7274275D2C0A202020202020202020202020226462223A2064625F636F6E6669675B276461746162617365275D2C0A20202020202020202020202022637572736F72636C617373223A20637572736F72732E44696374437572736F727D0A0A20202020202020202320544F444F20332E20E689A7E8A18CE5AFB9E5BA94E79A8453514CE68BBFE588B0E695B0E68DAE0A2020202020202020636F6E203D2070796D7973716C2E636F6E6E656374282A2A636F6E666967290A2020202020202020637572203D20636F6E2E637572736F7228290A20202020202020206375722E65786563757465286B77617267735B2253514C225D290A20202020202020207273203D206375722E6665746368616C6C28290A20202020202020206375722E636C6F736528290A2020202020202020636F6E2E636C6F736528290A20202020202020207072696E742822E695B0E68DAEE5BA93E69FA5E8AFA2E7BB93E69E9C3A222C207273290A0A20202020202020202320544F444F20342E20E9818DE58E86E7949FE68890E5AFB9E5BA94E79A84E695B0E68DAE0A20202020202020207661725F6E616D6573203D206B77617267735B22E5BC95E794A8E58F98E9878F225D2E73706C697428272C27290A2020202020202020726573756C74203D207B7D0A2020202020202020666F7220692C206461746120696E20656E756D65726174652872732C2073746172743D31293A0A202020202020202020202020666F72206A2C2076616C756520696E20656E756D6572617465287661725F6E616D6573293A0A20202020202020202020202020202020726573756C745B66277B7661725F6E616D65735B6A5D7D5F7B697D275D203D20646174612E676574287661725F6E616D65735B6A5D2920202320E6A0B9E68DAEE58F98E9878FE5908DE7A7B0E689BEE8AFBBE58F96E587BAE69DA5E79A84E58685E5AEB90A0A20202020202020202320544F444F20352E20E68A8AE5AFB9E5BA94E79A84E695B0E68DAEE58699E585A5E588B0E585A8E5B180E9818DE58E86E4B8AD0A2020202020202020675F636F6E7465787428292E7365745F62795F6469637428726573756C74290A20202020202020207072696E742822E585A8E5B180E58F98E9878FE79A84E695B0E68DAEE4B8BAEFBC9A222C20675F636F6E7465787428292E73686F775F64696374282929, '2024-09-12 16:04:31');
INSERT INTO `t_app_keyword` VALUES ('64', '输入数据-自定义', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"请输入你需要输入的内容\"}]', '7', 'input_context_ex', 'true', 0x696D706F727420686173686C69620A66726F6D2061707072756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A0A636C61737320696E7075745F636F6E746578745F65783A20202320636C617373E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A20202020646566205F5F696E69745F5F2873656C662C20647269766572293A20202320E8BF99E9878CE4B88DE794A8E58AA8EFBC8CE88EB7E58F96E6B58FE8A788E599A8E9A9B1E58AA8E79A840A202020202020202073656C662E647269766572203D206472697665720A0A202020202320E696B0E5A29EE585B3E994AEE5AD973A207469746C65E696ADE8A8800A2020202064656620696E7075745F636F6E746578745F65782873656C662C202A2A6B7761726773293A20202320E696B9E6B395E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A20202020202020206B6579203D20686173686C69622E6D643528737472286B77617267735B225FE9A1B5E99DA2E58583E7B4A0225D292E656E636F64652829292E68657864696765737428290A202020202020202023202320E4BB8EE585A8E5B180E58F98E9878FE88EB7E58F96E5AFB9E5BA94E79A84E58583E7B4A0656C655F646174610A2020202020202020616C6C5F656C655F64617461203D20675F636F6E7465787428292E6765745F6469637428225F706167655F656C656D656E7422290A2020202020202020656C655F64617461203D20616C6C5F656C655F646174615B6B65795D0A202020202020202073656C662E6472697665722E66696E645F656C656D656E7428656C655F646174615B22E5AE9AE4BD8DE696B9E5BC8F225D2C20656C655F646174615B22E79BAEE6A087E5AFB9E8B1A1225D292E73656E645F6B657973286B77617267735B22E695B0E68DAEE58685E5AEB9225D29, '2024-09-12 22:34:26');
INSERT INTO `t_app_keyword` VALUES ('65', '滚动页面', '[{\"name\":\"定位方式\",\"placeholder\":\"请输入定位方式\"},{\"name\":\"目标对象\",\"placeholder\":\"请输入对应对象的值\"},{\"name\":\"滑动方向\",\"placeholder\":\"up 是向上，down代表下滑\"},{\"name\":\"滑动像素\",\"placeholder\":\"滑动的px\"}]', '1', 'page_swipe', 'true', '', '2024-09-18 14:42:53');

-- ----------------------------
-- Table structure for t_app_operationtype
-- ----------------------------
DROP TABLE IF EXISTS `t_app_operationtype`;
CREATE TABLE `t_app_operationtype` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '操作类型ID',
  `operation_type_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '操作类型名称',
  `ex_fun_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '操作类型方法名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_operationtype
-- ----------------------------
INSERT INTO `t_app_operationtype` VALUES ('1', '设备操作', 'driver_exec', '2024-01-11 22:21:48');
INSERT INTO `t_app_operationtype` VALUES ('2', '元素操作', 'options_exec', '2024-01-11 22:21:50');
INSERT INTO `t_app_operationtype` VALUES ('3', '断言操作', 'assert_exec', '2024-01-11 22:21:53');
INSERT INTO `t_app_operationtype` VALUES ('4', '等待操作', 'wait_exec', '2024-01-11 22:21:53');
INSERT INTO `t_app_operationtype` VALUES ('5', '数据库操作', 'sql_exec', '2024-05-09 12:08:19');
INSERT INTO `t_app_operationtype` VALUES ('6', 'iframe切换操作', '\r\niframe_exec', '2024-06-05 14:37:20');
INSERT INTO `t_app_operationtype` VALUES ('7', '自定义操作', 'custom_exec', '2024-06-21 15:09:02');

-- ----------------------------
-- Table structure for t_app_page
-- ----------------------------
DROP TABLE IF EXISTS `t_app_page`;
CREATE TABLE `t_app_page` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '页面ID',
  `page_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '页面名称',
  `page_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_app_page
-- ----------------------------
INSERT INTO `t_app_page` VALUES ('8', '首页', '当前项目首页', '5', '2024-09-12 22:07:37');

-- ----------------------------
-- Table structure for t_app_project
-- ----------------------------
DROP TABLE IF EXISTS `t_app_project`;
CREATE TABLE `t_app_project` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '项目编号',
  `project_name` varchar(255) DEFAULT NULL COMMENT '项目名称',
  `project_desc` varchar(255) DEFAULT NULL COMMENT '项目描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_app_project
-- ----------------------------
INSERT INTO `t_app_project` VALUES ('5', '读书屋项目', '读书屋 - 项目描述', '2024-04-19 00:04:33');
INSERT INTO `t_app_project` VALUES ('8', '58同城-项目 1.0', '项目描述', '2024-09-18 14:27:40');

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` smallint(1) DEFAULT NULL COMMENT '0，管理员 ,1 测试人员 ，2 其他类型',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES ('33', 'admin', '123', null, '2023-11-30 17:09:13');

-- ----------------------------
-- Table structure for t_web_browser
-- ----------------------------
DROP TABLE IF EXISTS `t_web_browser`;
CREATE TABLE `t_web_browser` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `enName` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `remote_url` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `browser_img` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `browser_version` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `browser_debug` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `driver_path` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `is_enabled` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_browser
-- ----------------------------
INSERT INTO `t_web_browser` VALUES ('1', '无头模式-谷歌浏览器-读书屋项目', 'chrome', '4', '', null, '120.0.0.1', '{\"goog:chromeOptions\": {\n		\"args\": [\n			\"--headless\", \n		   ]\n	}\n}', '2024-01-11 00:00:00', 'F:\\ProjectHcEdu\\tools\\chromedriver.exe', '1');
INSERT INTO `t_web_browser` VALUES ('4', '本地驱动-谷歌浏览器', 'chrome', '4', null, null, '120.0.0.1', '', '2024-01-11 00:00:00', 'F:\\ProjectHcEdu\\tools\\chromedriver.exe', '1');
INSERT INTO `t_web_browser` VALUES ('6', '界面运行-谷歌浏览器-读书屋项目', 'chrome', '4', '', null, null, '', '2024-06-13 00:00:00', '', '1');
INSERT INTO `t_web_browser` VALUES ('7', '远程运行-Grid', 'chrome', '4', 'http://192.168.31.71:4444', null, null, '', '2024-06-20 00:00:00', '', '1');
INSERT INTO `t_web_browser` VALUES ('8', '火狐浏览器', 'firefox', '4', '', null, null, '', '2024-06-29 00:00:00', '', '1');

-- ----------------------------
-- Table structure for t_web_collection_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_web_collection_detail`;
CREATE TABLE `t_web_collection_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `collection_info_id` int(255) DEFAULT NULL COMMENT '测试集合ID',
  `web_info_id` int(255) DEFAULT NULL COMMENT '测试用例ID',
  `ddt_param_data` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试用例DDT数据',
  `run_order` int(255) DEFAULT NULL COMMENT '执行顺序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=185 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_collection_detail
-- ----------------------------
INSERT INTO `t_web_collection_detail` VALUES ('143', '1', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-15 15:31:38');
INSERT INTO `t_web_collection_detail` VALUES ('148', '69', '69', '[]', '1', '2024-06-18 18:17:13');
INSERT INTO `t_web_collection_detail` VALUES ('149', '69', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-18 18:17:13');
INSERT INTO `t_web_collection_detail` VALUES ('150', '69', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-18 18:17:13');
INSERT INTO `t_web_collection_detail` VALUES ('151', '70', '69', '[]', '1', '2024-06-18 18:17:17');
INSERT INTO `t_web_collection_detail` VALUES ('152', '70', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-18 18:17:17');
INSERT INTO `t_web_collection_detail` VALUES ('153', '70', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-18 18:17:17');
INSERT INTO `t_web_collection_detail` VALUES ('154', '71', '69', '[]', '1', '2024-06-18 18:17:19');
INSERT INTO `t_web_collection_detail` VALUES ('155', '71', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-18 18:17:19');
INSERT INTO `t_web_collection_detail` VALUES ('156', '71', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-18 18:17:19');
INSERT INTO `t_web_collection_detail` VALUES ('157', '72', '69', '[]', '1', '2024-06-18 18:17:22');
INSERT INTO `t_web_collection_detail` VALUES ('158', '72', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-18 18:17:22');
INSERT INTO `t_web_collection_detail` VALUES ('159', '72', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-18 18:17:22');
INSERT INTO `t_web_collection_detail` VALUES ('160', '73', '69', '[]', '1', '2024-06-18 18:17:29');
INSERT INTO `t_web_collection_detail` VALUES ('161', '73', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-18 18:17:29');
INSERT INTO `t_web_collection_detail` VALUES ('162', '73', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-18 18:17:29');
INSERT INTO `t_web_collection_detail` VALUES ('163', '74', '69', '[]', null, '2024-06-20 20:15:33');
INSERT INTO `t_web_collection_detail` VALUES ('164', '74', '111', '[]', null, '2024-06-20 20:15:33');
INSERT INTO `t_web_collection_detail` VALUES ('165', '74', '112', '[]', null, '2024-06-20 20:15:34');
INSERT INTO `t_web_collection_detail` VALUES ('166', '74', '113', '[]', null, '2024-06-20 20:15:34');
INSERT INTO `t_web_collection_detail` VALUES ('167', '74', '114', '[]', null, '2024-06-20 20:15:35');
INSERT INTO `t_web_collection_detail` VALUES ('168', '75', '69', '[]', '1', '2024-06-20 20:19:16');
INSERT INTO `t_web_collection_detail` VALUES ('169', '75', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-20 20:19:16');
INSERT INTO `t_web_collection_detail` VALUES ('170', '75', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-20 20:19:16');
INSERT INTO `t_web_collection_detail` VALUES ('171', '76', '69', '[]', '1', '2024-06-20 20:19:17');
INSERT INTO `t_web_collection_detail` VALUES ('172', '76', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-20 20:19:17');
INSERT INTO `t_web_collection_detail` VALUES ('173', '76', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-20 20:19:17');
INSERT INTO `t_web_collection_detail` VALUES ('174', '77', '69', '[]', '1', '2024-06-20 20:19:18');
INSERT INTO `t_web_collection_detail` VALUES ('175', '77', '69', '[[{\"key\":\"desc\",\"value\":\"数据组3\"},{\"key\":\"username\",\"value\":\"15096268003\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '7', '2024-06-20 20:19:18');
INSERT INTO `t_web_collection_detail` VALUES ('176', '77', '69', '[[{\"key\":\"desc\",\"value\":\"数据组1\"},{\"key\":\"username\",\"value\":\"15096268001\"},{\"key\":\"password\",\"value\":\"123456\"}],[{\"key\":\"desc\",\"value\":\"数据组2\"},{\"key\":\"username\",\"value\":\"15096268002\"},{\"key\":\"password\",\"value\":\"123456\"}]]', '62', '2024-06-20 20:19:18');
INSERT INTO `t_web_collection_detail` VALUES ('177', '78', '69', '[]', null, '2024-06-25 14:12:56');
INSERT INTO `t_web_collection_detail` VALUES ('180', '79', '121', '[]', '1', '2024-06-25 18:09:54');
INSERT INTO `t_web_collection_detail` VALUES ('182', '82', '118', '[[{\"key\":\"desc\",\"value\":\"生成第一个邀请码\"}],[{\"key\":\"desc\",\"value\":\"生成第二个邀请码\"}],[{\"key\":\"desc\",\"value\":\"生成第三个邀请码\"}]]', '1', '2024-07-01 19:14:41');
INSERT INTO `t_web_collection_detail` VALUES ('183', '83', '123', '[[{\"key\":\"desc\",\"value\":\"第一组数据\"}],[{\"key\":\"desc\",\"value\":\"第二组数据\"}],[{\"key\":\"desc\",\"value\":\"第三组数据\"}]]', '1', '2024-07-01 22:41:48');
INSERT INTO `t_web_collection_detail` VALUES ('184', '84', '125', '[]', '1', '2024-07-01 23:03:56');

-- ----------------------------
-- Table structure for t_web_collection_info
-- ----------------------------
DROP TABLE IF EXISTS `t_web_collection_info`;
CREATE TABLE `t_web_collection_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '测试集合ID',
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `collection_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合名称',
  `collection_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合描述',
  `collection_env` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '测试集合全局变量',
  `browser_id` int(11) DEFAULT NULL COMMENT '浏览器ID',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_collection_info
-- ----------------------------
INSERT INTO `t_web_collection_info` VALUES ('1', '4', '测试计划集合', '1', '[]', '4', null);
INSERT INTO `t_web_collection_info` VALUES ('83', '4', '生成3个邀请码', '邀请码生成', '[]', '4', '2024-07-01 22:41:34');
INSERT INTO `t_web_collection_info` VALUES ('84', '4', 'Jenkin-定时刷新cookie', 'Jenkin-定时刷新cookie', '[]', '4', '2024-07-01 23:03:45');

-- ----------------------------
-- Table structure for t_web_database
-- ----------------------------
DROP TABLE IF EXISTS `t_web_database`;
CREATE TABLE `t_web_database` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `ref_name` varchar(255) DEFAULT NULL,
  `db_type` varchar(255) DEFAULT NULL,
  `db_info` varchar(255) DEFAULT NULL,
  `is_enabled` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_database
-- ----------------------------
INSERT INTO `t_web_database` VALUES ('121', '4', '读书屋测试数据库', 'dushuwu_mysql_1', 'Mysql', '{\"host\": \"192.168.1.111\", \"port\": 3306, \"username\": \"root\", \"password\": \"root\", \"database\": \"novel_plus\"}', '1', '2024-05-24 18:35:50');
INSERT INTO `t_web_database` VALUES ('128', '4', '读书屋数据库_哈米', 'mysql001', 'Mysql', '{         \"host\": \"120.25.127.201\",         \"port\": 3306,         \"username\": \"web_test\",         \"password\": \"Aa9999!\",         \"database\": \"novel-plus\"     }', '1', '2024-06-17 22:12:54');

-- ----------------------------
-- Table structure for t_web_ele
-- ----------------------------
DROP TABLE IF EXISTS `t_web_ele`;
CREATE TABLE `t_web_ele` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '元素ID',
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素名称',
  `project_id` int(11) DEFAULT NULL COMMENT '项目ID',
  `page_id` int(11) DEFAULT NULL COMMENT '页面ID',
  `location_method_id` int(11) DEFAULT NULL COMMENT '定位方式ID',
  `ele_location_exp` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素表达式',
  `ele_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '元素描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_ele
-- ----------------------------
INSERT INTO `t_web_ele` VALUES ('19', '用户名', '4', '11', '1', 'txtUName', '', '2024-06-19 18:26:57');
INSERT INTO `t_web_ele` VALUES ('20', '密码', '4', '11', '1', 'txtPassword', '', '2024-06-19 18:27:19');
INSERT INTO `t_web_ele` VALUES ('22', '退出按钮', '4', '13', '2', '//*[@id=\"headerUserInfo\"]/span/a[2]', '', '2024-06-20 14:58:08');
INSERT INTO `t_web_ele` VALUES ('23', '登录按钮', '4', '13', '2', '//*[@id=\"headerUserInfo\"]/span/a[1]', '', '2024-06-20 15:02:05');
INSERT INTO `t_web_ele` VALUES ('24', '搜索框', '4', '13', '1', 'searchKey', '', '2024-06-20 15:15:50');
INSERT INTO `t_web_ele` VALUES ('25', '登录按钮', '4', '11', '1', 'btnLogin', '', '2024-06-20 15:35:14');
INSERT INTO `t_web_ele` VALUES ('26', '登录成功-用户名', '4', '13', '2', '//*[@id=\"headerUserInfo\"]/span/a[1]', '', '2024-06-20 15:37:49');
INSERT INTO `t_web_ele` VALUES ('27', '搜索按钮', '4', '13', '2', '//*[@id=\"btnSearch\"]/i', '', '2024-06-20 15:40:23');
INSERT INTO `t_web_ele` VALUES ('28', '搜索列表书籍-第一本书', '4', '14', '2', '//*[@id=\"bookList\"]/tr[1]/td[3]', '', '2024-06-20 15:49:12');
INSERT INTO `t_web_ele` VALUES ('29', '加入书架按钮', '4', '12', '2', '//*[@id=\"cFavs\"]/a', '', '2024-06-20 16:05:05');
INSERT INTO `t_web_ele` VALUES ('30', '我的书架', '4', '13', '2', '//*[@id=\"headerUserInfo\"]/a', '', '2024-06-20 16:06:21');
INSERT INTO `t_web_ele` VALUES ('31', '我的书架最新书名', '4', '15', '2', '//*[@id=\"bookShelfList\"]/tr[1]/td[2]/a', '', '2024-06-20 16:08:09');
INSERT INTO `t_web_ele` VALUES ('32', '我的书架最新-继续阅读', '4', '15', '2', '//*[@id=\"bookShelfList\"]/tr[1]/td[5]/a', '', '2024-06-20 16:13:39');
INSERT INTO `t_web_ele` VALUES ('33', '评价按钮', '4', '12', '2', '//*[@id=\"showDetail\"]/div[1]/div/div[1]/div[1]/ul/li[5]/a/b', '', '2024-06-20 16:15:51');
INSERT INTO `t_web_ele` VALUES ('34', '发布评价', '4', '16', '2', '/html/body/div[2]/div/div[1]/div/div/div/div[1]/a', '', '2024-06-20 16:17:05');
INSERT INTO `t_web_ele` VALUES ('35', '评价文本框', '4', '16', '1', 'txtComment', '', '2024-06-20 16:18:06');
INSERT INTO `t_web_ele` VALUES ('36', '发表按钮', '4', '16', '2', '//*[@id=\"reply_bar\"]/div[2]/span[2]/a', '', '2024-06-20 16:18:36');
INSERT INTO `t_web_ele` VALUES ('37', '评价成功弹窗信息', '4', '16', '2', '//*[@id=\"layui-layer1\"]/div[2]', '', '2024-06-20 16:27:14');
INSERT INTO `t_web_ele` VALUES ('38', '我的反馈-入口', '4', '17', '2', '/html/body/div[2]/div/div[1]/ul/li[4]/a', '', '2024-06-20 16:30:41');
INSERT INTO `t_web_ele` VALUES ('39', '写反馈按钮', '4', '17', '2', '/html/body/div[2]/div/div[2]/div/div[1]/div/a', '', '2024-06-20 16:32:35');
INSERT INTO `t_web_ele` VALUES ('40', '反馈留言文本框', '4', '17', '1', 'txtDescription', '', '2024-06-20 16:33:34');
INSERT INTO `t_web_ele` VALUES ('41', '反馈提交按钮', '4', '17', '1', 'btnSave', '', '2024-06-20 16:34:05');
INSERT INTO `t_web_ele` VALUES ('42', '反馈列表-最新数据', '4', '17', '2', '//*[@id=\"feedbackList\"]/div/ul/li[2]', '', '2024-06-20 16:34:56');
INSERT INTO `t_web_ele` VALUES ('43', '头像元素', '4', '18', '5', 'file', '', '2024-06-20 16:46:18');
INSERT INTO `t_web_ele` VALUES ('44', '账号设置-入口', '4', '18', '2', '/html/body/div[2]/div/div[1]/ul/li[5]/a', '', '2024-06-20 16:47:38');
INSERT INTO `t_web_ele` VALUES ('45', '用户名', '4', '19', '5', 'username', '', '2024-06-20 16:55:56');
INSERT INTO `t_web_ele` VALUES ('46', '密码文本框', '4', '19', '5', 'password', '', '2024-06-20 16:56:23');
INSERT INTO `t_web_ele` VALUES ('47', '登录按钮', '4', '19', '1', 'login', '', '2024-06-20 16:56:55');
INSERT INTO `t_web_ele` VALUES ('48', '图片验证码', '4', '19', '1', 'imgVerify', '', '2024-06-20 16:57:50');
INSERT INTO `t_web_ele` VALUES ('49', '邀请码-文本框', '4', '20', '1', 'TxtGetCode', '', '2024-06-20 17:13:49');
INSERT INTO `t_web_ele` VALUES ('50', '作者笔名-文本框', '4', '20', '1', 'TxtNiceName', '', '2024-06-20 17:13:49');
INSERT INTO `t_web_ele` VALUES ('51', '手机号码-文本框', '4', '20', '1', 'TxtMobile', '', '2024-06-20 17:13:49');
INSERT INTO `t_web_ele` VALUES ('52', 'QQ或微信-文本框', '4', '20', '1', 'TxtQQ', '', '2024-06-20 17:13:49');
INSERT INTO `t_web_ele` VALUES ('53', '电子邮箱-文本框', '4', '20', '1', 'TxtEmail', '', '2024-06-20 17:13:49');
INSERT INTO `t_web_ele` VALUES ('54', '男女主角-按钮', '4', '20', '3', '男性主角选男频', '', '2024-06-20 17:16:45');
INSERT INTO `t_web_ele` VALUES ('55', '作家信息提交按钮', '4', '20', '1', 'btnSubmit', '', '2024-06-20 17:17:31');
INSERT INTO `t_web_ele` VALUES ('56', '作家专区-入口', '4', '20', '3', '作家专区', '', '2024-06-20 17:20:43');
INSERT INTO `t_web_ele` VALUES ('57', '图片验证码文本框', '4', '19', '1', 'verify', '', '2024-06-20 18:02:14');
INSERT INTO `t_web_ele` VALUES ('58', '邀请码入口', '4', '21', '3', '邀请码管理', '', '2024-06-20 19:05:56');
INSERT INTO `t_web_ele` VALUES ('59', '添加按钮', '4', '21', '2', '/html/body/div[1]/div/div/div/div[1]/div[1]/button[1]', '', '2024-06-20 19:06:34');
INSERT INTO `t_web_ele` VALUES ('60', '增加邀请码弹窗', '4', '21', '1', 'layui-layer-iframe2', '', '2024-06-20 19:09:17');
INSERT INTO `t_web_ele` VALUES ('61', '邀请码ID', '4', '21', '1', 'inviteCode', '', '2024-06-20 19:10:00');
INSERT INTO `t_web_ele` VALUES ('62', '邀请码到期日期', '4', '21', '1', 'validityTime', '', '2024-06-20 19:10:32');
INSERT INTO `t_web_ele` VALUES ('63', '邀请码-确定按钮', '4', '21', '2', '//*[@id=\"signupForm\"]/div[3]/div/button', '', '2024-06-20 19:11:00');
INSERT INTO `t_web_ele` VALUES ('64', '作家管理菜单', '4', '21', '2', '//*[@id=\"side-menu\"]/li[5]/a/span[1]', '', '2024-06-21 21:41:49');
INSERT INTO `t_web_ele` VALUES ('65', '主体-窗口iframe', '4', '21', '5', 'iframe7', '', '2024-06-21 21:54:12');
INSERT INTO `t_web_ele` VALUES ('66', '搜索框', '4', '21', '1', 'inviteCode', '', '2024-06-21 22:15:03');
INSERT INTO `t_web_ele` VALUES ('67', '搜索按钮', '4', '21', '2', '/html/body/div[1]/div/div/div/div[1]/div[2]/button', '', '2024-06-21 22:15:30');
INSERT INTO `t_web_ele` VALUES ('68', '搜索结果的第一个邀请码', '4', '21', '2', '//*[@id=\"exampleTable\"]/tbody/tr/td[3]', '', '2024-06-21 22:16:16');
INSERT INTO `t_web_ele` VALUES ('69', '作品管理-创建创建', '4', '20', '3', '创建作品', '', '2024-06-24 15:27:13');
INSERT INTO `t_web_ele` VALUES ('70', '作品管理-发布小说', '4', '20', '3', '发布小说', '', '2024-06-24 15:29:45');
INSERT INTO `t_web_ele` VALUES ('71', '作品管理-作品方向', '4', '20', '1', 'workDirection', '', '2024-06-24 16:14:06');
INSERT INTO `t_web_ele` VALUES ('72', '作品管理-分类', '4', '20', '1', 'catId', '', '2024-06-24 16:15:58');
INSERT INTO `t_web_ele` VALUES ('73', '作品管理-小说名', '4', '20', '1', 'bookName', '', '2024-06-24 16:16:48');
INSERT INTO `t_web_ele` VALUES ('74', '作品管理-小说封面', '4', '20', '1', 'file0', '', '2024-06-24 16:17:21');
INSERT INTO `t_web_ele` VALUES ('75', '作品管理-小说介绍', '4', '20', '1', 'bookDesc', '', '2024-06-24 16:17:51');
INSERT INTO `t_web_ele` VALUES ('76', '作品管理-提交按钮', '4', '20', '1', 'btnRegister', '', '2024-06-24 16:18:32');
INSERT INTO `t_web_ele` VALUES ('77', '邀请日期-最后一个数据', '4', '21', '2', '//*[@id=\"laydate_table\"]/tbody/tr[6]/td[7]', '', '2024-06-29 19:29:42');

-- ----------------------------
-- Table structure for t_web_ele_location
-- ----------------------------
DROP TABLE IF EXISTS `t_web_ele_location`;
CREATE TABLE `t_web_ele_location` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `location_method_name` varchar(50) COLLATE utf8_bin DEFAULT NULL,
  `location_method_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_ele_location
-- ----------------------------
INSERT INTO `t_web_ele_location` VALUES ('1', 'id', '通过ID进行定位', '2024-01-11 21:58:23');
INSERT INTO `t_web_ele_location` VALUES ('2', 'xpath', '通过XPATH进行定位', '2024-01-11 21:58:29');
INSERT INTO `t_web_ele_location` VALUES ('3', 'link text', '通过链接的文本来定位', '2024-01-11 21:58:27');
INSERT INTO `t_web_ele_location` VALUES ('4', 'partial link text', '通过链接的部分文本来定位', '2024-01-11 21:58:31');
INSERT INTO `t_web_ele_location` VALUES ('5', 'name', '通过元素的name来定位', '2024-01-11 21:58:34');
INSERT INTO `t_web_ele_location` VALUES ('6', 'tag name', '通过标签名来定位元素，比如链接的标签<a></a>', '2024-01-11 21:58:36');
INSERT INTO `t_web_ele_location` VALUES ('7', 'class name', ' 通过元素的class属性来定位', '2024-01-11 21:58:39');
INSERT INTO `t_web_ele_location` VALUES ('8', 'css selector', '通过css选择器来定位元素', '2024-01-11 21:58:41');

-- ----------------------------
-- Table structure for t_web_history
-- ----------------------------
DROP TABLE IF EXISTS `t_web_history`;
CREATE TABLE `t_web_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `collection_info_id` int(11) DEFAULT NULL COMMENT '测试集合ID',
  `history_desc` varchar(255) DEFAULT NULL COMMENT '运行记录简述',
  `history_detail` varchar(255) DEFAULT NULL COMMENT '运行详细记录',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=153 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_history
-- ----------------------------
INSERT INTO `t_web_history` VALUES ('101', '1', ' 2 failed, 1 passed in 33.18s ', '9a47509e-8932-428c-ace9-ec4e1b1d554d', '2024-06-15 16:18:32');
INSERT INTO `t_web_history` VALUES ('102', '1', ' 2 failed, 1 passed in 40.47s ', '0d652cc2-fb76-483f-b992-5825c03ccf89', '2024-06-19 15:50:41');
INSERT INTO `t_web_history` VALUES ('103', '1', ' 3 failed in 30.51s ', '41bc18a1-dd11-4fd5-88ec-2f371c500a26', '2024-06-19 15:52:41');
INSERT INTO `t_web_history` VALUES ('104', '1', ' 3 failed in 11.52s ', 'e865bbca-683f-43a5-9f38-f98eda65167e', '2024-06-19 15:55:27');
INSERT INTO `t_web_history` VALUES ('110', '79', ' 1 passed in 13.96s ', 'cd24ae15-95d8-415b-8887-8bfb2ce376d2', '2024-06-25 18:17:35');
INSERT INTO `t_web_history` VALUES ('111', '79', ' 1 passed in 15.17s ', '4a3472d8-fc44-49bd-a7e3-a02fb630d013', '2024-06-25 18:41:22');
INSERT INTO `t_web_history` VALUES ('112', '79', ' 1 passed in 14.58s ', '7159c1c3-006f-44d4-a53d-f2b003092af9', '2024-06-25 18:46:21');
INSERT INTO `t_web_history` VALUES ('113', '79', ' 1 passed in 14.60s ', 'b207de88-9e4e-439e-abd2-1c032ab8f0ba', '2024-06-25 18:52:19');
INSERT INTO `t_web_history` VALUES ('114', '79', ' 1 passed in 14.30s ', 'b5e93176-8fbe-43f3-918f-696f1b7370a9', '2024-06-25 18:57:19');
INSERT INTO `t_web_history` VALUES ('115', '79', ' 1 passed in 14.46s ', '8d201668-862d-45b4-99d1-c64ce6c5e0e3', '2024-06-25 19:02:19');
INSERT INTO `t_web_history` VALUES ('116', '79', ' 1 passed in 14.51s ', '2ab6cf72-4976-41ea-94d3-55dfaf7fc5b2', '2024-06-25 19:07:19');
INSERT INTO `t_web_history` VALUES ('117', '82', ' 3 passed in 95.48s (0:01:35) ', 'bfada1e1-9963-440e-912e-1d9a4761d595', '2024-07-01 19:23:50');
INSERT INTO `t_web_history` VALUES ('118', '83', ' 1 skipped in 1.00s ', 'f26e91b0-4b44-44e9-a933-a5f618969aad', '2024-07-01 22:43:12');
INSERT INTO `t_web_history` VALUES ('119', '83', ' 1 skipped in 1.02s ', '9cf3b9a1-d295-4704-94fd-4963a20dbe91', '2024-07-01 22:43:58');
INSERT INTO `t_web_history` VALUES ('120', '83', ' 1 skipped in 9.21s ', 'b1b92b4e-7619-49c3-90b5-e4eb5dda5872', '2024-07-01 22:46:28');
INSERT INTO `t_web_history` VALUES ('121', '83', ' 1 passed in 55.11s ', '5af2372d-ae40-4bf1-913e-d23281d088d8', '2024-07-01 22:48:15');
INSERT INTO `t_web_history` VALUES ('122', '83', ' 1 passed in 63.98s (0:01:03) ', 'b22adb73-89f8-4737-bbe4-d5775083e1d0', '2024-07-01 22:49:56');
INSERT INTO `t_web_history` VALUES ('123', '83', ' 2 failed, 1 passed in 126.92s (0:02:06) ', '21a621af-cd42-448a-af32-5e85eb007bc9', '2024-07-01 22:53:59');
INSERT INTO `t_web_history` VALUES ('124', '84', ' 1 passed in 22.59s ', '325f76de-7645-494d-b421-67b3099f84e6', '2024-07-01 23:20:28');
INSERT INTO `t_web_history` VALUES ('125', '84', ' 1 passed in 21.20s ', '079fd5cf-1c90-4907-a2db-8d85e6fcd1a1', '2024-07-01 23:23:29');
INSERT INTO `t_web_history` VALUES ('126', '84', ' 1 passed in 19.32s ', 'e1184024-9386-4717-b67e-37f239e5d1f8', '2024-07-01 23:25:26');
INSERT INTO `t_web_history` VALUES ('127', '84', ' 1 passed in 19.50s ', '1c64c27b-ad64-4e2d-9ffd-45f8b36e8d82', '2024-07-01 23:27:26');
INSERT INTO `t_web_history` VALUES ('128', '84', ' 1 passed in 19.23s ', '121e7048-50ba-4b64-b72b-23770520d90c', '2024-07-01 23:29:26');
INSERT INTO `t_web_history` VALUES ('129', '84', ' 1 passed in 19.10s ', '7ac3c651-d408-4606-a578-ea89c0d0badf', '2024-07-01 23:31:26');
INSERT INTO `t_web_history` VALUES ('130', '84', ' 1 passed in 19.53s ', 'aef071ac-e2fb-4f76-86ef-c6b1e827de16', '2024-07-01 23:33:26');
INSERT INTO `t_web_history` VALUES ('131', '84', ' 1 passed in 19.19s ', 'f2454155-1135-48fc-a51a-ae26785b93d9', '2024-07-01 23:35:26');
INSERT INTO `t_web_history` VALUES ('132', '84', ' 1 passed in 19.03s ', '8cedfb35-ba1c-4a0e-9806-00ba48210194', '2024-07-01 23:37:25');
INSERT INTO `t_web_history` VALUES ('133', '84', ' 1 passed in 19.57s ', '5e3227d7-3628-4a36-9cfe-eb3efb6589aa', '2024-07-01 23:39:26');
INSERT INTO `t_web_history` VALUES ('134', '84', ' 1 passed in 19.59s ', '3563a483-060e-459b-9206-a3d506e8e59b', '2024-07-01 23:41:26');
INSERT INTO `t_web_history` VALUES ('135', '84', ' 1 passed in 19.65s ', 'c3bd2516-37e1-4471-a353-24b740615941', '2024-07-01 23:43:26');
INSERT INTO `t_web_history` VALUES ('136', '84', ' 1 passed in 18.98s ', '9a983eb8-e18a-4545-a562-f304f59c0207', '2024-07-01 23:45:25');
INSERT INTO `t_web_history` VALUES ('137', '84', ' 1 passed in 19.02s ', '9a105fc3-b6a7-4125-a854-e76ee9624e94', '2024-07-01 23:47:25');
INSERT INTO `t_web_history` VALUES ('138', '84', ' 1 passed in 19.44s ', '3a5fa682-d08b-4c5c-814d-704979947017', '2024-07-01 23:49:26');
INSERT INTO `t_web_history` VALUES ('139', '84', ' 1 passed in 20.19s ', '2c0e3002-f3f7-4957-b629-f4cef5db43b6', '2024-07-01 23:51:27');
INSERT INTO `t_web_history` VALUES ('140', '84', ' 1 passed in 19.64s ', '713b80cb-0459-4e2e-809f-4d5003a6b3ce', '2024-07-01 23:53:27');
INSERT INTO `t_web_history` VALUES ('141', '84', ' 1 passed in 19.66s ', '44f75cec-d4aa-40ac-8802-fcf0ea4380e9', '2024-07-01 23:55:26');
INSERT INTO `t_web_history` VALUES ('142', '84', ' 1 passed in 18.68s ', '5ada97a0-937e-49d0-9e68-bd8d2691ee98', '2024-07-01 23:57:25');
INSERT INTO `t_web_history` VALUES ('143', '84', ' 1 passed in 19.09s ', '665219f7-6930-4646-b682-7f9f1b03eccb', '2024-07-01 23:59:26');
INSERT INTO `t_web_history` VALUES ('144', '84', ' 1 passed in 19.28s ', '72484e50-81d4-4763-a3ae-096c6f020616', '2024-07-02 00:01:26');
INSERT INTO `t_web_history` VALUES ('145', '84', ' 1 passed in 19.66s ', 'fac01c55-69f3-4574-9131-5afc5780b5d5', '2024-07-02 00:03:26');
INSERT INTO `t_web_history` VALUES ('146', '84', ' 1 passed in 20.27s ', 'b69120c5-a669-494d-b98f-75f99dedfda6', '2024-07-02 00:05:27');
INSERT INTO `t_web_history` VALUES ('147', '84', ' 1 passed in 18.98s ', '6a82ef22-803d-41f7-9db3-e022c85a23a5', '2024-07-02 00:07:25');
INSERT INTO `t_web_history` VALUES ('148', '84', ' 1 passed in 18.76s ', '6c3aa4c3-5cdc-49bd-82d1-072e6d30052f', '2024-07-02 00:09:25');
INSERT INTO `t_web_history` VALUES ('149', '84', ' 1 passed in 19.28s ', '27884794-9cac-48ec-9f33-3b319bd62010', '2024-07-02 00:11:26');
INSERT INTO `t_web_history` VALUES ('150', '84', ' 1 passed in 19.86s ', '1392eb8e-4ea0-44e9-ad03-75828172df25', '2024-07-02 00:13:26');
INSERT INTO `t_web_history` VALUES ('151', '84', ' 1 passed in 18.74s ', 'e202d641-ed0f-463e-a132-cfb6f0c8b239', '2024-07-02 00:15:25');
INSERT INTO `t_web_history` VALUES ('152', '84', ' 1 passed in 18.89s ', 'efe01ebf-fa08-4f94-b42c-18f9572a9de1', '2024-07-02 00:17:25');

-- ----------------------------
-- Table structure for t_web_info
-- ----------------------------
DROP TABLE IF EXISTS `t_web_info`;
CREATE TABLE `t_web_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'WEB用例编号',
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `case_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '用例名称',
  `case_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '用例描述',
  `param_data` text COLLATE utf8_bin COMMENT '调试变量',
  `pre_request` text COLLATE utf8_bin COMMENT '执行前事件',
  `post_request` text COLLATE utf8_bin COMMENT '执行后事件',
  `is_pre` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '是否前置用例',
  `debug_info` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '调试信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_info
-- ----------------------------
INSERT INTO `t_web_info` VALUES ('69', '4', 'DSW_登录测试用例测试', '登录\n', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D5D, 0x7072696E742822E689A7E8A18CE5898D2E2E2E2229, 0x7072696E742822E689A7E8A18CE5908E2E2E2E2229, '1', null, '2024-06-13 16:52:35');
INSERT INTO `t_web_info` VALUES ('111', '4', 'DSW-登录之后退出登录', '登录-退出', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D5D, '', '', '0', null, '2024-06-20 14:53:48');
INSERT INTO `t_web_info` VALUES ('112', '4', 'DSW-搜索对应的书籍', '登录-搜索', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D2C7B226B6579223A22626F6F6B4E616D65222C2276616C7565223A22E58AA8E789A9E5869BE59BA2227D5D, '', '', '1', null, '2024-06-20 15:12:48');
INSERT INTO `t_web_info` VALUES ('113', '4', 'DSW-登录-搜索-加入书架', '登录-搜索-加入书架\n', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D2C7B226B6579223A22626F6F6B4E616D65222C2276616C7565223A22E68891E79A84313233E58F8DE6B4BEE7949FE6B6AF227D5D, '', '', '1', null, '2024-06-20 15:54:33');
INSERT INTO `t_web_info` VALUES ('114', '4', 'DSW-评论书籍', '登录-搜索-加入书架-继续阅读-评论（已经评论的就不能评论）', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D5D, '', '', '0', null, '2024-06-20 16:02:42');
INSERT INTO `t_web_info` VALUES ('115', '4', 'DSW-发布我的反馈', ' 登录-我的反馈-写反馈', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D2C7B226B6579223A22666565646261636B44617461222C2276616C7565223A22E8AFBEE4B88AE6BC94E7A4BAE58F8DE9A688E59388E59388E59388227D5D, '', '', '0', null, '2024-06-20 16:29:25');
INSERT INTO `t_web_info` VALUES ('122', '4', 'DSW-后台登录', '后台登录', 0x5B5D, '', '', '1', null, '2024-07-01 21:46:11');
INSERT INTO `t_web_info` VALUES ('123', '4', 'DSW-后台添加邀请码', '登录-添加邀请码', 0x5B5D, '', '', '0', null, '2024-07-01 21:52:21');
INSERT INTO `t_web_info` VALUES ('124', '4', 'DSW-发布小说功能', '必须成为作家', 0x5B7B226B6579223A22757365726E616D65222C2276616C7565223A223135303936323638303031227D2C7B226B6579223A2270617373776F7264222C2276616C7565223A22313233343536227D5D, '', '', '0', null, '2024-07-01 22:33:53');
INSERT INTO `t_web_info` VALUES ('125', '4', 'DSW-免登录的COOKIE', '提前：一定是需要手动获取的值', 0x5B5D, '', '', '1', null, '2024-07-01 22:58:31');
INSERT INTO `t_web_info` VALUES ('126', '4', '测试', '', 0x5B5D, '', '', '0', null, '2024-07-04 14:16:16');

-- ----------------------------
-- Table structure for t_web_info_pre
-- ----------------------------
DROP TABLE IF EXISTS `t_web_info_pre`;
CREATE TABLE `t_web_info_pre` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `web_info_id` int(11) DEFAULT NULL,
  `pre_info_id` int(11) DEFAULT NULL,
  `run_order` int(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_info_pre
-- ----------------------------
INSERT INTO `t_web_info_pre` VALUES ('104', '111', '69', '1', '2024-06-20 14:53:51');
INSERT INTO `t_web_info_pre` VALUES ('110', '113', '69', '1', '2024-06-20 15:59:59');
INSERT INTO `t_web_info_pre` VALUES ('111', '113', '112', '2', '2024-06-20 16:00:00');
INSERT INTO `t_web_info_pre` VALUES ('115', '114', '69', null, '2024-06-20 16:14:26');
INSERT INTO `t_web_info_pre` VALUES ('117', '115', '69', null, '2024-06-20 16:37:21');
INSERT INTO `t_web_info_pre` VALUES ('126', '112', '69', null, '2024-06-26 21:16:42');
INSERT INTO `t_web_info_pre` VALUES ('128', '123', '122', null, '2024-07-01 21:53:22');
INSERT INTO `t_web_info_pre` VALUES ('129', '124', '69', null, '2024-07-01 22:33:58');

-- ----------------------------
-- Table structure for t_web_info_step
-- ----------------------------
DROP TABLE IF EXISTS `t_web_info_step`;
CREATE TABLE `t_web_info_step` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '步骤编号',
  `web_info_id` int(11) DEFAULT NULL COMMENT '用例信息ID',
  `key_word_id` int(11) DEFAULT NULL COMMENT '关键字ID',
  `step_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '步骤描述',
  `ref_variable` text COLLATE utf8_bin COMMENT '引用数据',
  `run_order` int(255) DEFAULT NULL COMMENT '运行顺序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=247 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_info_step
-- ----------------------------
INSERT INTO `t_web_info_step` VALUES ('106', '62', '1', '11111', 0x7B22E695B0E68DAEE58685E5AEB9223A223131313131227D, '1', '2024-06-12 19:00:13');
INSERT INTO `t_web_info_step` VALUES ('107', '62', '1', '55555', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A22313131222C22E79BAEE6A087E5AFB9E8B1A1223A22323232222C22E695B0E68DAEE58685E5AEB9223A22333333227D, '5', '2024-06-12 19:00:24');
INSERT INTO `t_web_info_step` VALUES ('108', '62', '6', '33333', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A223333333331222C22E79BAEE6A087E5AFB9E8B1A1223A22333333333332227D, '3', '2024-06-12 19:00:48');
INSERT INTO `t_web_info_step` VALUES ('110', '69', '1', '进入到登录页面', 0x7B22E695B0E68DAEE58685E5AEB9223A22687474703A2F2F3132302E32352E3132372E3230313A31383030312F757365722F6C6F67696E2E68746D6C227D, '0', '2024-06-13 17:13:51');
INSERT INTO `t_web_info_step` VALUES ('111', '69', '5', '输入用户名', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22747874554E616D65222C22E695B0E68DAEE58685E5AEB9223A227B7B757365726E616D657D7D222C225FE9A1B5E99DA2E58583E7B4A0223A5B31312C31395D7D, '1', '2024-06-13 17:14:15');
INSERT INTO `t_web_info_step` VALUES ('112', '69', '5', '输入密码', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A2274787450617373776F7264222C22E695B0E68DAEE58685E5AEB9223A227B7B70617373776F72647D7D222C225FE9A1B5E99DA2E58583E7B4A0223A5B31312C32305D7D, '2', '2024-06-13 17:14:38');
INSERT INTO `t_web_info_step` VALUES ('113', '69', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2233227D, '3', '2024-06-13 17:15:15');
INSERT INTO `t_web_info_step` VALUES ('114', '69', '6', '点击确定按钮', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226E616D65222C22E79BAEE6A087E5AFB9E8B1A1223A2262746E4C6F67696E222C225FE9A1B5E99DA2E58583E7B4A0223A5B31312C32355D7D, '4', '2024-06-13 17:15:37');
INSERT INTO `t_web_info_step` VALUES ('115', '69', '13', '判断是否跳转到登录页面', 0x7B22E695B0E68DAEE58685E5AEB9223A22687474703A2F2F3132302E32352E3132372E3230313A31383030312F227D, '5', '2024-06-13 17:15:56');
INSERT INTO `t_web_info_step` VALUES ('116', '69', '18', '判断标题', 0x7B22E695B0E68DAEE58685E5AEB9223A22E8AFBBE4B9A6E5B18B5FE58E9FE5889BE5B08FE8AFB4E7BD91E7AB99227D, '6', '2024-06-13 17:16:18');
INSERT INTO `t_web_info_step` VALUES ('119', '106', '1', '3', 0x7B7D, '4', '2024-06-15 16:44:03');
INSERT INTO `t_web_info_step` VALUES ('120', '107', '2', '65', 0x7B7D, '4', '2024-06-15 16:45:19');
INSERT INTO `t_web_info_step` VALUES ('122', '109', '1', '2321', 0x7B7D, '1', '2024-06-15 17:32:57');
INSERT INTO `t_web_info_step` VALUES ('123', '81', '1', '测试用例名称1步骤1', 0x7B22E695B0E68DAEE58685E5AEB9223A223435333435227D, '1', '2024-06-15 18:03:53');
INSERT INTO `t_web_info_step` VALUES ('124', '110', '1', '打开登录页面', 0x7B22E695B0E68DAEE58685E5AEB9223A22687474703A2F2F3132302E32352E3132372E3230313A31383030312F227D, '1', '2024-06-15 20:13:50');
INSERT INTO `t_web_info_step` VALUES ('125', '110', '5', '输入用户名', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A226964222C22E79BAEE6A087E5AFB9E8B1A1223A22E783ADE69C9BE783ADE69C9BE783ADE69C9B222C22E695B0E68DAEE58685E5AEB9223A22313537333738313237333238393337227D, '2', '2024-06-15 20:14:26');
INSERT INTO `t_web_info_step` VALUES ('126', '69', '19', '获取数据库数据', 0x7B2253514C223A2253454C45435420757365726E616D652C6E69636B5F6E616D652046524F4D2060757365726020574845524520757365726E616D65203D205C2231353039363236383030315C22222C22E5BC95E794A8E58F98E9878F223A22757365726E616D652C6E69636B5F6E616D65222C22E695B0E68DAEE5BA93223A226D7973716C303031222C225FE695B0E68DAEE5BA93223A226D7973716C303031222C22205FE695B0E68DAEE5BA93223A226D7973716C303031227D, '7', '2024-06-17 22:05:30');
INSERT INTO `t_web_info_step` VALUES ('127', '69', '7', '判断数据库和当前的用户名一致', 0x7B22E5AE9AE4BD8DE696B9E5BC8F223A227870617468222C22E79BAEE6A087E5AFB9E8B1A1223A222F2F2A5B4069643D2768656164657255736572496E666F275D2F7370616E2F615B315D222C22E695B0E68DAEE58685E5AEB9223A227B7B6E69636B5F6E616D655F317D7D222C225FE9A1B5E99DA2E58583E7B4A0223A5B31332C32365D7D, '8', '2024-06-17 22:22:48');
INSERT INTO `t_web_info_step` VALUES ('130', '81', '1', '测试用例名称1步骤2', 0x7B7D, '2', '2024-06-19 15:35:52');
INSERT INTO `t_web_info_step` VALUES ('131', '81', '1', '测试用例名称1步骤4', 0x7B7D, '4', '2024-06-19 15:36:08');
INSERT INTO `t_web_info_step` VALUES ('132', '81', '1', '测试用例名称1步骤3', 0x7B7D, '3', '2024-06-19 15:36:21');
INSERT INTO `t_web_info_step` VALUES ('136', '111', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2233227D, '1', '2024-06-20 14:56:23');
INSERT INTO `t_web_info_step` VALUES ('137', '111', '6', '点击退出功能', 0x7B22E79BAEE6A087E5AFB9E8B1A1223A222F2F2A5B4069643D5C2268656164657255736572496E666F5C225D2F7370616E2F615B325D222C22E5AE9AE4BD8DE696B9E5BC8F223A227870617468222C225FE9A1B5E99DA2E58583E7B4A0223A5B31332C32325D7D, '2', '2024-06-20 14:57:23');
INSERT INTO `t_web_info_step` VALUES ('138', '111', '7', '判断是否退出', 0x7B22E79BAEE6A087E5AFB9E8B1A1223A222F2F2A5B4069643D5C2268656164657255736572496E666F5C225D2F7370616E2F615B315D222C22E5AE9AE4BD8DE696B9E5BC8F223A227870617468222C22E695B0E68DAEE58685E5AEB9223A22E799BBE5BD95222C225FE9A1B5E99DA2E58583E7B4A0223A5B31332C32335D7D, '3', '2024-06-20 15:01:46');
INSERT INTO `t_web_info_step` VALUES ('139', '112', '5', '输入书籍名称', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31332C32345D2C22E695B0E68DAEE58685E5AEB9223A227B7B626F6F6B4E616D657D7D227D, '1', '2024-06-20 15:39:00');
INSERT INTO `t_web_info_step` VALUES ('140', '112', '6', '点击搜索按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31332C32375D7D, '2', '2024-06-20 15:39:50');
INSERT INTO `t_web_info_step` VALUES ('141', '112', '8', '判断书名包含这个字符', 0x7B22E695B0E68DAEE58685E5AEB9223A227B7B626F6F6B4E616D657D7D222C225FE9A1B5E99DA2E58583E7B4A0223A5B31342C32385D7D, '3', '2024-06-20 15:45:08');
INSERT INTO `t_web_info_step` VALUES ('142', '113', '6', '点击对应的书籍', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31342C32385D7D, '1', '2024-06-20 15:57:09');
INSERT INTO `t_web_info_step` VALUES ('143', '113', '6', '点击加入书架按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31322C32395D7D, '2', '2024-06-20 16:04:24');
INSERT INTO `t_web_info_step` VALUES ('144', '113', '6', '进入到我的书架页面', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31332C33305D7D, '3', '2024-06-20 16:06:55');
INSERT INTO `t_web_info_step` VALUES ('145', '113', '8', '检查最新加入的书架的书籍是否成功', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31352C33315D2C22E695B0E68DAEE58685E5AEB9223A227B7B626F6F6B4E616D657D7D227D, '4', '2024-06-20 16:08:49');
INSERT INTO `t_web_info_step` VALUES ('146', '114', '6', '点击我的书架', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31332C33305D7D, '1', '2024-06-20 16:14:46');
INSERT INTO `t_web_info_step` VALUES ('147', '114', '6', '点击继续阅读', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31352C33325D7D, '2', '2024-06-20 16:15:03');
INSERT INTO `t_web_info_step` VALUES ('148', '114', '6', '点击评价按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31322C33335D7D, '3', '2024-06-20 16:16:21');
INSERT INTO `t_web_info_step` VALUES ('149', '114', '6', '点击发表评价按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31362C33345D7D, '4', '2024-06-20 16:17:34');
INSERT INTO `t_web_info_step` VALUES ('150', '114', '5', '输入评价内容', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31362C33355D2C22E695B0E68DAEE58685E5AEB9223A22E59388E7B1B3E69DA5E8AF84E4BBB7227D, '5', '2024-06-20 16:19:01');
INSERT INTO `t_web_info_step` VALUES ('151', '114', '6', '点击发表按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31362C33365D7D, '6', '2024-06-20 16:19:32');
INSERT INTO `t_web_info_step` VALUES ('152', '114', '8', '判断是否评论成功', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31362C33375D2C22E695B0E68DAEE58685E5AEB9223A22E8AF84E4BBB7E68890E58A9F227D, '7', '2024-06-20 16:27:47');
INSERT INTO `t_web_info_step` VALUES ('153', '115', '6', '点击我的书架', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31332C33305D7D, '1', '2024-06-20 16:31:06');
INSERT INTO `t_web_info_step` VALUES ('154', '115', '6', '点击我的反馈', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31372C33385D7D, '2', '2024-06-20 16:31:17');
INSERT INTO `t_web_info_step` VALUES ('155', '115', '6', '点击写反馈按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31372C33395D7D, '3', '2024-06-20 16:32:53');
INSERT INTO `t_web_info_step` VALUES ('156', '115', '5', '输入反馈内容', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31372C34305D2C22E695B0E68DAEE58685E5AEB9223A227B7B666565646261636B446174617D7D227D, '4', '2024-06-20 16:35:25');
INSERT INTO `t_web_info_step` VALUES ('157', '115', '6', '点击反馈提交按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31372C34315D7D, '5', '2024-06-20 16:36:34');
INSERT INTO `t_web_info_step` VALUES ('158', '115', '8', '检查是否反馈成功', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31372C34325D2C22E695B0E68DAEE58685E5AEB9223A22E68891E5B0B1E4BDA0E79A84E9A284E69C9FE7BB93E69E9CE5A4B1E8B4A5227D, '6', '2024-06-20 16:37:05');
INSERT INTO `t_web_info_step` VALUES ('210', '122', '1', '进入到后台管理系统页面', 0x7B22E695B0E68DAEE58685E5AEB9223A22687474703A2F2F6E6F76656C2D61646D696E2E6863746573746564752E636F6D2F6C6F67696E227D, '1', '2024-07-01 21:46:28');
INSERT INTO `t_web_info_step` VALUES ('211', '122', '5', '输入用户名', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31392C34355D2C22E695B0E68DAEE58685E5AEB9223A22E6B58BE8AF95E69D83E99990E8B4A6E58FB7227D, '2', '2024-07-01 21:47:11');
INSERT INTO `t_web_info_step` VALUES ('212', '122', '5', '输入密码', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31392C34365D2C22E695B0E68DAEE58685E5AEB9223A2263657368697175616E7869616E7A68616E6768616F227D, '3', '2024-07-01 21:47:29');
INSERT INTO `t_web_info_step` VALUES ('213', '122', '46', '验证图片的验证码', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31392C34385D2C22E5BC95E794A8E58F98E9878F223A22636F646544617461227D, '4', '2024-07-01 21:48:39');
INSERT INTO `t_web_info_step` VALUES ('214', '122', '5', '输入验证码数据', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31392C35375D2C22E695B0E68DAEE58685E5AEB9223A227B7B636F6465446174617D7D227D, '5', '2024-07-01 21:49:30');
INSERT INTO `t_web_info_step` VALUES ('215', '122', '6', '点击登录按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B31392C34375D7D, '6', '2024-07-01 21:50:02');
INSERT INTO `t_web_info_step` VALUES ('216', '122', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '7', '2024-07-01 21:50:17');
INSERT INTO `t_web_info_step` VALUES ('217', '123', '6', '点击作家管理菜单', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36345D7D, '1', '2024-07-01 21:54:27');
INSERT INTO `t_web_info_step` VALUES ('218', '123', '6', '点击邀请码管理页面', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C35385D7D, '2', '2024-07-01 21:54:50');
INSERT INTO `t_web_info_step` VALUES ('219', '123', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '3', '2024-07-01 21:57:22');
INSERT INTO `t_web_info_step` VALUES ('220', '123', '47', '切换到对应iframe', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36355D7D, '4', '2024-07-01 22:02:07');
INSERT INTO `t_web_info_step` VALUES ('221', '123', '6', '点击添加按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C35395D7D, '5', '2024-07-01 22:02:27');
INSERT INTO `t_web_info_step` VALUES ('222', '123', '47', '切换到添加页面', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36305D7D, '6', '2024-07-01 22:03:28');
INSERT INTO `t_web_info_step` VALUES ('223', '123', '5', '输入邀请码', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36315D2C22E695B0E68DAEE58685E5AEB9223A227B7B6E756D6265727D7D227D, '7', '2024-07-01 22:04:31');
INSERT INTO `t_web_info_step` VALUES ('224', '123', '6', '点击日期控件', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36325D7D, '8', '2024-07-01 22:05:20');
INSERT INTO `t_web_info_step` VALUES ('225', '123', '6', '点击到期时间', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C37375D7D, '9', '2024-07-01 22:05:35');
INSERT INTO `t_web_info_step` VALUES ('226', '123', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2233227D, '10', '2024-07-01 22:05:56');
INSERT INTO `t_web_info_step` VALUES ('227', '123', '6', '点击提交按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36335D7D, '11', '2024-07-01 22:06:38');
INSERT INTO `t_web_info_step` VALUES ('228', '123', '48', '退出iframe', 0x7B7D, '12', '2024-07-01 22:08:41');
INSERT INTO `t_web_info_step` VALUES ('229', '123', '5', '输入对应的搜索数据', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36365D2C22E695B0E68DAEE58685E5AEB9223A227B7B6E756D6265727D7D227D, '13', '2024-07-01 22:09:10');
INSERT INTO `t_web_info_step` VALUES ('230', '123', '6', '点击搜索按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36375D7D, '14', '2024-07-01 22:09:29');
INSERT INTO `t_web_info_step` VALUES ('231', '123', '7', '判断第一个数据id是否一致', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32312C36385D2C22E695B0E68DAEE58685E5AEB9223A227B7B6E756D6265727D7D227D, '15', '2024-07-01 22:09:59');
INSERT INTO `t_web_info_step` VALUES ('232', '123', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2233227D, '16', '2024-07-01 22:10:14');
INSERT INTO `t_web_info_step` VALUES ('233', '123', '53', '生成邀请码', 0x7B22E58F98E9878FE5908D223A226E756D626572227D, '6', '2024-07-01 22:29:30');
INSERT INTO `t_web_info_step` VALUES ('234', '124', '6', '点击作家专区', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32302C35365D7D, '1', '2024-07-01 22:34:47');
INSERT INTO `t_web_info_step` VALUES ('235', '124', '44', '切换到作家专区的窗口', 0x7B7D, '2', '2024-07-01 22:35:12');
INSERT INTO `t_web_info_step` VALUES ('236', '124', '6', '点击发布小说按钮', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32302C37305D7D, '3', '2024-07-01 22:35:42');
INSERT INTO `t_web_info_step` VALUES ('237', '124', '52', '选择作品方向', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32302C37315D7D, '4', '2024-07-01 22:36:36');
INSERT INTO `t_web_info_step` VALUES ('238', '124', '52', '选择分类', 0x7B225FE9A1B5E99DA2E58583E7B4A0223A5B32302C37325D7D, '5', '2024-07-01 22:36:53');
INSERT INTO `t_web_info_step` VALUES ('239', '124', '4', '强制等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '6', '2024-07-01 22:37:15');
INSERT INTO `t_web_info_step` VALUES ('240', '125', '1', '打开网址', 0x7B22E695B0E68DAEE58685E5AEB9223A22687474703A2F2F3132302E32352E3132372E3230313A31383030312F227D, '1', '2024-07-01 22:58:49');
INSERT INTO `t_web_info_step` VALUES ('241', '125', '50', '添加cookie，跳过登录', 0x7B22E695B0E68DAEE58685E5AEB9223A227B5C226E616D655C223A205C22417574686F72697A6174696F6E5C222C20202020202020202020202020202020202020205C2276616C75655C223A205C2265794A68624763694F694A49557A55784D694A392E65794A6C654841694F6A45334D6A41304E5441324D544973496E4E3159694936496E7463496D6C6B584349364D5463354D5441314E6A4D344E6A597A4F5467334D6A41774D437863496E567A5A584A755957316C58434936584349784E5441354E6A49324F4441774D5677694C467769626D6C6A6130356862575663496A7063496B686862576C63496E30694C434A6A636D56686447566B496A6F784E7A45354F4451314F4445794E44553166512E776C497330314671484C426D7537453445445659694842707242594C657A69464F707548595F6E58695075576E57544A3569565564715F483865397379414F4773345F304B72624D3472744161324E31734D376943515C227D227D, '2', '2024-07-01 23:00:10');
INSERT INTO `t_web_info_step` VALUES ('242', '125', '4', '强制等待一下', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '3', '2024-07-01 23:00:25');
INSERT INTO `t_web_info_step` VALUES ('243', '126', '1', '打开浏览器', 0x7B22E695B0E68DAEE58685E5AEB9223A2268747470733A2F2F7777772E62616964752E636F6D2F227D, '1', '2024-07-04 14:16:35');
INSERT INTO `t_web_info_step` VALUES ('244', '126', '4', '等待', 0x7B22E695B0E68DAEE58685E5AEB9223A2235227D, '2', '2024-07-04 14:16:45');
INSERT INTO `t_web_info_step` VALUES ('245', '126', '3', '最大化浏览器', 0x7B7D, '3', '2024-07-04 14:16:56');
INSERT INTO `t_web_info_step` VALUES ('246', '126', '2', '关闭', 0x7B7D, '4', '2024-07-04 14:17:29');

-- ----------------------------
-- Table structure for t_web_keyword
-- ----------------------------
DROP TABLE IF EXISTS `t_web_keyword`;
CREATE TABLE `t_web_keyword` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '关键字编号',
  `name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '关键字名称',
  `keyword_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '关键字描述',
  `operation_type_id` int(11) DEFAULT NULL COMMENT '操作类型ID',
  `keyword_fun_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '方法名',
  `is_enabled` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '方法体',
  `keyword_value` text COLLATE utf8_bin COMMENT '是否启动',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_keyword
-- ----------------------------
INSERT INTO `t_web_keyword` VALUES ('1', '打开页面', '[{\"name\":\"数据内容\",\"placeholder\":\"网址信息\"}]', '1', 'open_browser', 'true', '', '2024-04-13 21:06:14');
INSERT INTO `t_web_keyword` VALUES ('2', '关闭浏览器', '[]', '1', 'quit_browser', 'true', null, '2024-04-13 21:29:07');
INSERT INTO `t_web_keyword` VALUES ('3', '最大化浏览器', '[]', '1', 'maximized_browser', 'true', null, '2024-04-13 21:29:12');
INSERT INTO `t_web_keyword` VALUES ('4', '强制等待', '[{\"name\":\"数据内容\",\"placeholder\":\"请输入需要等待的时间\"}]', '4', 'wait_sleep', 'true', null, '2024-04-15 15:03:40');
INSERT INTO `t_web_keyword` VALUES ('5', '输入内容', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{ \"name\": \"数据内容\", \"placeholder\": \"你要输入的内容\" }]', '2', 'input_context', 'true', null, '2024-04-18 23:57:20');
INSERT INTO `t_web_keyword` VALUES ('6', '点击元素', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"}]', '2', 'option_click', 'true', null, '2024-04-20 17:55:41');
INSERT INTO `t_web_keyword` VALUES ('7', '断言-文本等于', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_text_eql', 'true', null, '2024-04-20 17:55:44');
INSERT INTO `t_web_keyword` VALUES ('8', '断言-文本包含', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_text_in', 'true', null, '2024-04-20 17:55:48');
INSERT INTO `t_web_keyword` VALUES ('9', '断言-文本大于', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_text_gre', 'true', null, '2024-04-20 17:55:55');
INSERT INTO `t_web_keyword` VALUES ('10', '断言-文本小于', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_text_less', 'true', null, '2024-04-20 17:55:58');
INSERT INTO `t_web_keyword` VALUES ('11', '断言-文本不等于', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_text_noeql', 'true', null, '2024-04-20 17:56:02');
INSERT INTO `t_web_keyword` VALUES ('12', '断言-文本不包含', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"预期值\"}]', '3', 'assert_notin', 'true', null, '2024-05-08 13:54:50');
INSERT INTO `t_web_keyword` VALUES ('13', '断言-判断是否跳转至URL', '[{\"name\":\"数据内容\",\"placeholder\":\"请输入你预期的URL\"}]', '3', 'assert_browser_url', 'true', null, '2024-05-13 21:11:40');
INSERT INTO `t_web_keyword` VALUES ('14', '隐式等待', '[{\"name\":\"数据内容\",\"placeholder\":\"请输入需要等待的时间\"}]', '4', 'im_sleep', 'true', null, '2024-05-14 14:49:31');
INSERT INTO `t_web_keyword` VALUES ('15', '显示等待', '[]', '4', 'ec_sleep', 'true', null, '2024-05-14 14:49:54');
INSERT INTO `t_web_keyword` VALUES ('16', '关闭当前窗口', '[]', '1', 'close_browser', 'true', null, '2024-05-24 15:33:57');
INSERT INTO `t_web_keyword` VALUES ('17', 'MYSQL查询-手动输入', '[{\"name\":\"数据库\",\"placeholder\":\"使用项目中哪个数据库\"},{\"name\":\"SQL\",\"placeholder\":\"执行的SQL语句\"},{\"name\":\"引用变量\",\"placeholder\":\"查询结果中的字段\"}]', '5', 'mysql_sql_exec', 'true', null, '2024-05-24 15:44:08');
INSERT INTO `t_web_keyword` VALUES ('18', '断言-浏览器标题是否一致', '[{\"name\":\"数据内容\",\"placeholder\":\"请输入期望的浏览器标题\"}]', '3', 'assert_browser_title', 'true', null, '2024-05-24 15:47:17');
INSERT INTO `t_web_keyword` VALUES ('19', 'MySQL查询-下拉列表', '[{\"name\":\" _数据库\",\"placeholder\":\"使用项目中哪个数据库\"},{\"name\":\"SQL\",\"placeholder\":\"执行的SQL语句\"},{\"name\":\"引用变量\",\"placeholder\":\"提取的变量，多个用逗号分隔\"}]', '5', 'mysql_query_exec', 'true', '', '2024-06-03 01:06:48');
INSERT INTO `t_web_keyword` VALUES ('40', '数据库查询-哈米', '[{\"name\":\"SQL\",\"placeholder\":\"输入你需要填写的SQL\"},{\"name\":\"引用变量\",\"placeholder\":\"对应的变量名，和SQL字段名一一对应\"},{\"name\":\"数据库\",\"placeholder\":\"引用的数据库名\"}]', '5', 'mysql_query_hami', 'true', 0x66726F6D2073656C656E69756D20696D706F72742077656264726976657220202320E5BC95E585A5E6B58FE8A788E599A8E9A9B1E58AA8E5AFB9E8B1A10A66726F6D2077656272756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A696D706F727420616C6C75726520202320E5BC95E585A5616C6C7572650A0A696D706F72742070796D7973716C0A66726F6D2070796D7973716C20696D706F727420637572736F72730A0A0A636C617373206D7973716C5F71756572795F68616D693A0A20202020646566205F5F696E69745F5F2873656C662C20647269766572293A0A202020202020202073656C662E647269766572203D206472697665720A0A20202020646566206D7973716C5F71756572795F68616D692873656C662C202A2A6B7761726773293A0A20202020202020202320544F444F20312E20E4BB8E636F6E746578742E79616D6C20E88EB7E58F96E5AFB9E5BA94E695B0E68DAEE5BA93E695B0E68DAE0A202020202020202064625F636F6E666967203D20675F636F6E7465787428292E6765745F6469637428225F646174616261736522295B6B77617267735B22E695B0E68DAEE5BA93225D5D0A0A20202020202020202320544F444F20322E20E8BF9BE8A18CE695B0E68DAEE79A84E8A7A3E69E900A2020202020202020636F6E666967203D207B0A20202020202020202020202022686F7374223A2064625F636F6E6669675B27686F7374275D2C0A2020202020202020202020202275736572223A2064625F636F6E6669675B27757365726E616D65275D2C0A2020202020202020202020202270617373776F7264223A2064625F636F6E6669675B2770617373776F7264275D2C0A20202020202020202020202022706F7274223A2064625F636F6E6669675B27706F7274275D2C0A202020202020202020202020226462223A2064625F636F6E6669675B276461746162617365275D2C0A20202020202020202020202022637572736F72636C617373223A20637572736F72732E44696374437572736F727D0A0A20202020202020202320544F444F20332E20E689A7E8A18CE5AFB9E5BA94E79A8453514CE68BBFE588B0E695B0E68DAE0A2020202020202020636F6E203D2070796D7973716C2E636F6E6E656374282A2A636F6E666967290A2020202020202020637572203D20636F6E2E637572736F7228290A202020202020202023206375722E657865637574652853514C290A20202020202020206375722E65786563757465286B77617267735B2253514C225D290A20202020202020207273203D206375722E6665746368616C6C28290A20202020202020206375722E636C6F736528290A2020202020202020636F6E2E636C6F736528290A20202020202020207072696E742822E695B0E68DAEE5BA93E69FA5E8AFA2E7BB93E69E9C3A222C207273290A0A20202020202020202320544F444F20342E20E9818DE58E86E7949FE68890E5AFB9E5BA94E79A84E695B0E68DAE0A202020202020202023207661725F6E616D6573203D207661722E73706C697428272C27290A20202020202020207661725F6E616D6573203D206B77617267735B22E5BC95E794A8E58F98E9878F225D2E73706C697428272C27290A2020202020202020726573756C74203D207B7D0A2020202020202020666F7220692C206461746120696E20656E756D65726174652872732C2073746172743D31293A0A202020202020202020202020666F72206A2C2076616C756520696E20656E756D6572617465287661725F6E616D6573293A0A20202020202020202020202020202020726573756C745B66277B7661725F6E616D65735B6A5D7D5F7B697D275D203D20646174612E676574287661725F6E616D65735B6A5D2920202320E6A0B9E68DAEE58F98E9878FE5908DE7A7B0E689BEE8AFBBE58F96E587BAE69DA5E79A84E58685E5AEB90A0A20202020202020202320544F444F20352E20E68A8AE5AFB9E5BA94E79A84E695B0E68DAEE58699E585A5E588B0E585A8E5B180E9818DE58E86E4B8AD0A2020202020202020675F636F6E7465787428292E7365745F62795F6469637428726573756C74290A20202020202020207072696E742822E585A8E5B180E58F98E9878FE79A84E695B0E68DAEE4B8BAEFBC9A222C20675F636F6E7465787428292E73686F775F64696374282929, '2024-06-17 22:00:45');
INSERT INTO `t_web_keyword` VALUES ('42', '数据库查询操作', '[{\"name\":\"_数据库\",\"placeholder\":\"请选择你的数据库\"},{\"name\":\"SQL\",\"placeholder\":\"请输入你的需要查询的SQL\"},{\"name\":\"引用变量\",\"placeholder\":\"对应的变量名和SQL字段名一一对应\"}]', '7', 'mysql_query_ex', 'true', 0x66726F6D2073656C656E69756D20696D706F72742077656264726976657220202320E5BC95E585A5E6B58FE8A788E599A8E9A9B1E58AA8E5AFB9E8B1A10A66726F6D2077656272756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A696D706F727420616C6C75726520202320E5BC95E585A5616C6C7572650A0A696D706F72742070796D7973716C0A66726F6D2070796D7973716C20696D706F727420637572736F72730A0A0A636C617373206D7973716C5F71756572795F65783A0A20202020646566205F5F696E69745F5F2873656C662C20647269766572293A0A202020202020202073656C662E647269766572203D206472697665720A0A20202020646566206D7973716C5F71756572795F65782873656C662C202A2A6B7761726773293A0A20202020202020202320544F444F20312E20E4BB8E636F6E746578742E79616D6C20E88EB7E58F96E5AFB9E5BA94E695B0E68DAEE5BA93E695B0E68DAE0A202020202020202064625F636F6E666967203D20675F636F6E7465787428292E6765745F6469637428225F646174616261736522295B6B77617267735B225FE695B0E68DAEE5BA93225D5D0A0A20202020202020202320544F444F20322E20E8BF9BE8A18CE695B0E68DAEE79A84E8A7A3E69E900A2020202020202020636F6E666967203D207B0A20202020202020202020202022686F7374223A2064625F636F6E6669675B27686F7374275D2C0A2020202020202020202020202275736572223A2064625F636F6E6669675B27757365726E616D65275D2C0A2020202020202020202020202270617373776F7264223A2064625F636F6E6669675B2770617373776F7264275D2C0A20202020202020202020202022706F7274223A2064625F636F6E6669675B27706F7274275D2C0A202020202020202020202020226462223A2064625F636F6E6669675B276461746162617365275D2C0A20202020202020202020202022637572736F72636C617373223A20637572736F72732E44696374437572736F727D0A0A20202020202020202320544F444F20332E20E689A7E8A18CE5AFB9E5BA94E79A8453514CE68BBFE588B0E695B0E68DAE0A2020202020202020636F6E203D2070796D7973716C2E636F6E6E656374282A2A636F6E666967290A2020202020202020637572203D20636F6E2E637572736F7228290A202020202020202023206375722E657865637574652853514C290A20202020202020206375722E65786563757465286B77617267735B2253514C225D290A20202020202020207273203D206375722E6665746368616C6C28290A20202020202020206375722E636C6F736528290A2020202020202020636F6E2E636C6F736528290A20202020202020207072696E742822E695B0E68DAEE5BA93E69FA5E8AFA2E7BB93E69E9C3A222C207273290A0A20202020202020202320544F444F20342E20E9818DE58E86E7949FE68890E5AFB9E5BA94E79A84E695B0E68DAE0A202020202020202023207661725F6E616D6573203D207661722E73706C697428272C27290A20202020202020207661725F6E616D6573203D206B77617267735B22E5BC95E794A8E58F98E9878F225D2E73706C697428272C27290A2020202020202020726573756C74203D207B7D0A2020202020202020666F7220692C206461746120696E20656E756D65726174652872732C2073746172743D31293A0A202020202020202020202020666F72206A2C2076616C756520696E20656E756D6572617465287661725F6E616D6573293A0A20202020202020202020202020202020726573756C745B66277B7661725F6E616D65735B6A5D7D5F7B697D275D203D20646174612E676574287661725F6E616D65735B6A5D2920202320E6A0B9E68DAEE58F98E9878FE5908DE7A7B0E689BEE8AFBBE58F96E587BAE69DA5E79A84E58685E5AEB90A0A20202020202020202320544F444F20352E20E68A8AE5AFB9E5BA94E79A84E695B0E68DAEE58699E585A5E588B0E585A8E5B180E9818DE58E86E4B8AD0A2020202020202020675F636F6E7465787428292E7365745F62795F6469637428726573756C74290A20202020202020207072696E742822E585A8E5B180E58F98E9878FE79A84E695B0E68DAEE4B8BAEFBC9A222C20675F636F6E7465787428292E73686F775F64696374282929, '2024-06-18 15:26:54');
INSERT INTO `t_web_keyword` VALUES ('43', '输入数据', '[{\"name\":\"_页面元素\",\"placeholder\":\"请选择你需要操作的元素\"},{\"name\":\"数据内容\",\"placeholder\":\"请输入你需要输入的内容\"}]', '7', 'input_context_ex', 'true', 0x23202D2A2D20636F64696E673A207574662D38202D2A2D0A23204054696D65203A20323032342F362F31392031393A32320A232040417574686F72203A2048616D690A696D706F727420686173686C69620A0A66726F6D2073656C656E69756D20696D706F72742077656264726976657220202320E5BC95E585A5E6B58FE8A788E599A8E9A9B1E58AA8E5AFB9E8B1A10A66726F6D2077656272756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A0A636C61737320696E7075745F636F6E746578745F65783A20202320636C617373E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A20202020646566205F5F696E69745F5F2873656C662C206472697665723A20776562647269766572293A20202320E8BF99E9878CE4B88DE794A8E58AA8EFBC8CE88EB7E58F96E6B58FE8A788E599A8E9A9B1E58AA8E79A840A202020202020202073656C662E647269766572203D206472697665720A0A202020202320E696B0E5A29EE585B3E994AEE5AD973A207469746C65E696ADE8A8800A2020202064656620696E7075745F636F6E746578745F65782873656C662C202A2A6B7761726773293A20202320E696B9E6B395E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A20202020202020206B6579203D20686173686C69622E6D643528737472286B77617267735B225FE9A1B5E99DA2E58583E7B4A0225D292E656E636F64652829292E68657864696765737428290A202020202020202023202320E4BB8EE585A8E5B180E58F98E9878FE88EB7E58F96E5AFB9E5BA94E79A84E58583E7B4A0656C655F646174610A2020202020202020616C6C5F656C655F64617461203D20675F636F6E7465787428292E6765745F6469637428225F706167655F656C656D656E7422290A2020202020202020656C655F64617461203D20616C6C5F656C655F646174615B6B65795D0A202020202020202073656C662E6472697665722E66696E645F656C656D656E7428656C655F646174615B22E5AE9AE4BD8DE696B9E5BC8F225D2C20656C655F646174615B22E79BAEE6A087E5AFB9E8B1A1225D292E73656E645F6B657973286B77617267735B22E695B0E68DAEE58685E5AEB9225D290A, '2024-06-19 18:09:30');
INSERT INTO `t_web_keyword` VALUES ('44', '切换最新窗口', '[]', '1', 'switch_to_latest_handle', 'true', '', '2024-06-20 17:27:17');
INSERT INTO `t_web_keyword` VALUES ('45', '切换到指定窗口', '[{\"name\":\"数据内容\",\"placeholder\":\"输入需要切换的窗口ID\"}]', '1', 'switch_to_appoint_handle', 'true', '', '2024-06-20 17:29:33');
INSERT INTO `t_web_keyword` VALUES ('46', '图片验证码识别', '[{\"name\":\"_页面元素\",\"placeholder\":\"选择需要的元素\"},{\"name\":\"引用变量\",\"placeholder\":\"图片保存的文件名\"}]', '2', 'image_recognition', 'true', '', '2024-06-20 18:00:14');
INSERT INTO `t_web_keyword` VALUES ('47', '切换到指定窗口', '[{\"name\":\"_页面元素\",\"placeholder\":\"选择你要切入的iframe\"}]', '6', 'iframe_switch_to', 'true', '', '2024-06-21 15:15:32');
INSERT INTO `t_web_keyword` VALUES ('48', '退出到上一层iframe', '[]', '6', 'iframe_to_parent_frame', 'true', '', '2024-06-21 15:16:12');
INSERT INTO `t_web_keyword` VALUES ('49', '退出到最外层iframe', '[]', '6', 'iframe_to_default_content', 'true', '', '2024-06-21 15:16:43');
INSERT INTO `t_web_keyword` VALUES ('50', 'cookie验证', '[{\"name\":\"数据内容\",\"placeholder\":\"字典格式，比如{“key”:\\\"value\\\"}\"}]', '1', 'cookie_verify', 'true', '', '2024-06-24 22:22:45');
INSERT INTO `t_web_keyword` VALUES ('51', 'Select下拉列表-指定下标', '[{\"name\":\"_页面元素\",\"placeholder\":\"选择要操作的Select下拉列表\"},{\"name\":\"数据内容\",\"placeholder\":\"输入你需要选择的下标\"}]', '2', 'select_option_index ', 'true', '', '2024-06-24 22:36:11');
INSERT INTO `t_web_keyword` VALUES ('52', 'Select下拉列表-随机', '[{\"name\":\"_页面元素\",\"placeholder\":\"选择要操作的Select的下拉列表\"}]', '2', 'select_option_random', 'true', '', '2024-06-24 22:37:17');
INSERT INTO `t_web_keyword` VALUES ('53', '随机生成6位数的数字', '[{\"name\":\"变量名\",\"placeholder\":\"存储的变量名\"}]', '7', 'random_six_digit_number', 'true', 0x23202D2A2D20636F64696E673A205554462D38202D2A2D0A23202D2DE7A4BAE4BE8BE4BBA3E7A0812D2DE8AFB7E6A0B9E68DAEE99C80E8A681E7BC96E586990A66726F6D2073656C656E69756D20696D706F72742077656264726976657220202320E5BC95E585A5E6B58FE8A788E599A8E9A9B1E58AA8E5AFB9E8B1A10A66726F6D2077656272756E2E636F72652E676C6F62616C436F6E7465787420696D706F727420675F636F6E7465787420202320E5BC95E585A5E585A8E5B180E58F98E9878F0A696D706F727420616C6C75726520202320E5BC95E585A5616C6C7572650A0A0A636C6173732072616E646F6D5F7369785F64696769745F6E756D6265723A20202320636C617373E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A20202020646566205F5F696E69745F5F2873656C662C206472697665723A20776562647269766572293A20202320E8BF99E9878CE4B88DE794A8E58AA8EFBC8CE88EB7E58F96E6B58FE8A788E599A8E9A9B1E58AA8E79A840A202020202020202073656C662E647269766572203D206472697665720A0A202020202320E696B0E5A29EE585B3E994AEE5AD973A207469746C65E696ADE8A8800A202020206465662072616E646F6D5F7369785F64696769745F6E756D6265722873656C662C202A2A6B7761726773293A20202320E696B9E6B395E5908DE7A7B020E5BF85E9A1BBE4B88EE585B3E994AEE5AD97E5908DE7A7B0E4B880E887B40A2020202020202020696D706F72742072616E646F6D0A20202020202020202320E7949FE68890E4B880E4B8AA36E4BD8DE695B0E79A84E99A8FE69CBAE695B020200A202020202020202072616E646F6D5F7369785F64696769745F6E756D626572203D2072616E646F6D2E72616E64696E74283130303030302C20393939393939290A2020202020202020675F636F6E7465787428292E7365745F64696374286B77617267735B22E58F98E9878FE5908D225D2C2072616E646F6D5F7369785F64696769745F6E756D626572290A, '2024-06-29 19:41:37');

-- ----------------------------
-- Table structure for t_web_operationtype
-- ----------------------------
DROP TABLE IF EXISTS `t_web_operationtype`;
CREATE TABLE `t_web_operationtype` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '操作类型ID',
  `operation_type_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '操作类型名称',
  `ex_fun_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '操作类型方法名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_operationtype
-- ----------------------------
INSERT INTO `t_web_operationtype` VALUES ('1', '浏览器操作', 'webdriver_exec', '2024-01-11 22:21:48');
INSERT INTO `t_web_operationtype` VALUES ('2', '元素操作', 'options_exec', '2024-01-11 22:21:50');
INSERT INTO `t_web_operationtype` VALUES ('3', '断言操作', 'assert_exec', '2024-01-11 22:21:53');
INSERT INTO `t_web_operationtype` VALUES ('4', '等待操作', 'wait_exec', '2024-01-11 22:21:53');
INSERT INTO `t_web_operationtype` VALUES ('5', '数据库操作', 'sql_exec', '2024-05-09 12:08:19');
INSERT INTO `t_web_operationtype` VALUES ('6', 'iframe切换操作', '\r\niframe_exec', '2024-06-05 14:37:20');
INSERT INTO `t_web_operationtype` VALUES ('7', '自定义操作', 'custom_exec', '2024-06-21 15:09:02');

-- ----------------------------
-- Table structure for t_web_page
-- ----------------------------
DROP TABLE IF EXISTS `t_web_page`;
CREATE TABLE `t_web_page` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '页面ID',
  `page_name` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '页面名称',
  `page_desc` varchar(255) COLLATE utf8_bin DEFAULT NULL,
  `project_id` int(255) DEFAULT NULL COMMENT '项目ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- ----------------------------
-- Records of t_web_page
-- ----------------------------
INSERT INTO `t_web_page` VALUES ('11', '登录页面', '', '4', '2024-06-19 18:25:59');
INSERT INTO `t_web_page` VALUES ('12', '阅读页面', '', '4', '2024-06-19 18:26:10');
INSERT INTO `t_web_page` VALUES ('13', '主页面', '', '4', '2024-06-20 14:57:47');
INSERT INTO `t_web_page` VALUES ('14', '搜索页面', '', '4', '2024-06-20 15:46:35');
INSERT INTO `t_web_page` VALUES ('15', '我的书架', '', '4', '2024-06-20 16:07:48');
INSERT INTO `t_web_page` VALUES ('16', '评价页面', '', '4', '2024-06-20 16:16:47');
INSERT INTO `t_web_page` VALUES ('17', '我的反馈', '', '4', '2024-06-20 16:30:18');
INSERT INTO `t_web_page` VALUES ('18', '账号设置', '', '4', '2024-06-20 16:44:55');
INSERT INTO `t_web_page` VALUES ('19', '后台-登录页面', '', '4', '2024-06-20 16:55:36');
INSERT INTO `t_web_page` VALUES ('20', '作家专区', '', '4', '2024-06-20 17:11:11');
INSERT INTO `t_web_page` VALUES ('21', '后台-邀请码管理', '', '4', '2024-06-20 19:05:21');

-- ----------------------------
-- Table structure for t_web_project
-- ----------------------------
DROP TABLE IF EXISTS `t_web_project`;
CREATE TABLE `t_web_project` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '项目编号',
  `project_name` varchar(255) DEFAULT NULL COMMENT '项目名称',
  `project_desc` varchar(255) DEFAULT NULL COMMENT '项目描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_web_project
-- ----------------------------
INSERT INTO `t_web_project` VALUES ('4', '读书屋项目', 'http://120.25.127.201:18001/', '2024-04-19 00:04:33');
