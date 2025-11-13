/*
Navicat MySQL Data Transfer

Source Server         : 192.168.1.111
Source Server Version : 50741
Source Host           : 192.168.1.111:3306
Source Database       : platfrom

Target Server Type    : MYSQL
Target Server Version : 50741
File Encoding         : 65001

Date: 2024-08-14 16:48:31
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_api_case
-- ----------------------------
DROP TABLE IF EXISTS `t_api_case`;
CREATE TABLE `t_api_case` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用例编号',
  `api_info_id` int(11) NOT NULL COMMENT '关联接口ID',
  `collection_id` int(11) NOT NULL COMMENT '关联集合ID',
  `param_data` text COMMENT '参数化运行',
  `run_order` int(11) NOT NULL COMMENT '执行顺序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_case
-- ----------------------------
INSERT INTO `t_api_case` VALUES ('65', '12', '43', '{\n\"username\":\"lisi\",\n\"password\": \"123456\"\n}', '1', '2023-12-07 17:35:36');
INSERT INTO `t_api_case` VALUES ('71', '12', '43', null, '0', '2023-12-16 22:28:14');
INSERT INTO `t_api_case` VALUES ('72', '12', '43', null, '0', '2023-12-16 22:28:17');
INSERT INTO `t_api_case` VALUES ('73', '12', '43', null, '0', '2023-12-16 22:28:18');
INSERT INTO `t_api_case` VALUES ('74', '12', '43', null, '0', '2023-12-16 22:28:19');
INSERT INTO `t_api_case` VALUES ('75', '12', '45', null, '0', '2023-12-18 20:59:24');
INSERT INTO `t_api_case` VALUES ('76', '12', '45', null, '0', '2024-05-30 20:07:34');
INSERT INTO `t_api_case` VALUES ('77', '12', '45', null, '0', '2024-05-30 20:07:34');

-- ----------------------------
-- Table structure for t_api_collection
-- ----------------------------
DROP TABLE IF EXISTS `t_api_collection`;
CREATE TABLE `t_api_collection` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '集合编号',
  `project_id` int(11) DEFAULT NULL COMMENT '所属项目ID',
  `collection_name` varchar(255) DEFAULT NULL COMMENT '集合名称',
  `collection_desc` varchar(255) DEFAULT NULL COMMENT '集合描述',
  `collection_env` varchar(255) DEFAULT NULL COMMENT '运行环境数据',
  `collection_params` varchar(255) DEFAULT NULL COMMENT '参数化运行',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_collection
-- ----------------------------
INSERT INTO `t_api_collection` VALUES ('45', '10', 'test1', '测试', '', '[{\"username\":\"lisi\",\"password\":\"123456\"}]', '2023-12-18 20:59:20');

-- ----------------------------
-- Table structure for t_api_history
-- ----------------------------
DROP TABLE IF EXISTS `t_api_history`;
CREATE TABLE `t_api_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `collection_id` int(11) DEFAULT NULL COMMENT '测试集合ID',
  `history_desc` varchar(255) DEFAULT NULL COMMENT '运行记录简述',
  `history_detail` varchar(255) DEFAULT NULL COMMENT '运行详细记录',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_history
-- ----------------------------
INSERT INTO `t_api_history` VALUES ('28', '43', ' 1 error in 0.42s ', '2545885c-1ad0-4b79-80be-0b4fc278f1f2', '2023-12-13 21:11:54');
INSERT INTO `t_api_history` VALUES ('29', '43', ' 1 error in 0.71s ', '52945200-67f7-4735-bf1a-1be58728a465', '2023-12-15 16:11:47');
INSERT INTO `t_api_history` VALUES ('30', '43', ' 1 error in 0.96s ', '572d4c80-e137-4afd-8369-3b92c3996b56', '2023-12-18 19:33:32');
INSERT INTO `t_api_history` VALUES ('31', '43', ' 1 error in 0.68s ', '0fc69826-b6b0-4311-9fdf-c2fefd1da4c6', '2023-12-18 19:45:25');
INSERT INTO `t_api_history` VALUES ('32', '43', ' 1 error in 0.92s ', '0909b406-cfa0-4ba5-a496-265abb0ae21f', '2023-12-18 20:42:33');
INSERT INTO `t_api_history` VALUES ('33', '43', ' 1 error in 0.72s ', '7f7a475d-a262-4348-abfb-978366fb4679', '2023-12-18 20:42:39');
INSERT INTO `t_api_history` VALUES ('34', '43', ' 1 error in 0.69s ', 'd24656a7-39b9-4d76-98e4-3527d72287b4', '2023-12-18 20:53:27');
INSERT INTO `t_api_history` VALUES ('35', '45', ' 1 passed in 0.46s ', '9130885f-b2d8-437f-be90-d565669a2f43', '2023-12-18 20:59:32');
INSERT INTO `t_api_history` VALUES ('36', '45', ' 1 passed in 0.44s ', 'ef9d7132-c306-4fbf-9198-6ee0469e3a61', '2023-12-18 21:04:26');
INSERT INTO `t_api_history` VALUES ('37', '45', ' 1 passed in 0.39s ', '798707de-0fc7-4674-9688-66392e845260', '2023-12-18 21:05:15');
INSERT INTO `t_api_history` VALUES ('38', '45', ' 1 passed in 0.59s ', '5f0ba53a-6bd9-4dc8-8397-5f98f68b42b8', '2024-01-02 22:31:00');
INSERT INTO `t_api_history` VALUES ('39', '45', ' 1 passed in 0.39s ', 'ec84c66d-d20f-415c-abc3-042e52a9bcd6', '2024-01-02 22:31:11');
INSERT INTO `t_api_history` VALUES ('40', '45', ' 1 passed in 1.43s ', '8cf89c95-394b-486f-99c9-67544c5699f9', '2024-01-15 21:41:00');
INSERT INTO `t_api_history` VALUES ('41', '45', ' 1 passed in 0.88s ', '36b7b853-c204-4a2b-8c41-28bd694a2d54', '2024-02-01 12:35:01');

-- ----------------------------
-- Table structure for t_api_info
-- ----------------------------
DROP TABLE IF EXISTS `t_api_info`;
CREATE TABLE `t_api_info` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '接口用例编号',
  `project_id` int(11) NOT NULL COMMENT '项目ID',
  `module_id` int(11) NOT NULL COMMENT '模块ID',
  `api_name` varchar(255) DEFAULT NULL COMMENT '接口名称',
  `request_method` varchar(255) DEFAULT NULL COMMENT '请求方法',
  `request_url` varchar(255) DEFAULT NULL COMMENT '请求地址',
  `request_params` text COMMENT 'URL参数',
  `request_headers` text COMMENT '请求头',
  `debug_vars` text COMMENT '调试参数',
  `request_form_datas` text COMMENT 'form-data',
  `request_www_form_datas` text COMMENT 'www-form-data',
  `requests_json_data` text COMMENT 'json数据',
  `pre_request` text COMMENT '执行前事件',
  `post_request` text COMMENT '执行后事件',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_info
-- ----------------------------
INSERT INTO `t_api_info` VALUES ('12', '10', '7', '用户名密码登录', 'POST', 'http://shop-xo.hctestedu.com/index.php', '[{\"key\":\"s\",\"value\":\"/api/user/login\"},{\"key\":\"application\",\"value\":\"app\"}]', '[]', '[{\"key\":\"username\",\"value\":\"lisi\"},{\"key\":\"password\",\"value\":\"123456\"}]', '[]', '[{\"key\":\"type\",\"value\":\"username\"},{\"key\":\"accounts\",\"value\":\"{{username}}\"},{\"key\":\"pwd\",\"value\":\"{{password}}\"}]', '', '', '', '2023-12-06 15:13:57');

-- ----------------------------
-- Table structure for t_api_module
-- ----------------------------
DROP TABLE IF EXISTS `t_api_module`;
CREATE TABLE `t_api_module` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '模块编号',
  `project_id` int(11) NOT NULL COMMENT '所属项目ID',
  `module_name` varchar(255) DEFAULT NULL COMMENT '模块名称',
  `module_desc` varchar(255) DEFAULT NULL COMMENT '模块介绍',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_module
-- ----------------------------
INSERT INTO `t_api_module` VALUES ('7', '10', '用户模块', '登录-个人中心', '2023-12-06 15:11:24');

-- ----------------------------
-- Table structure for t_api_project
-- ----------------------------
DROP TABLE IF EXISTS `t_api_project`;
CREATE TABLE `t_api_project` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '项目编号',
  `project_name` varchar(255) DEFAULT NULL COMMENT '项目名称',
  `project_desc` varchar(255) DEFAULT NULL COMMENT '项目描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_api_project
-- ----------------------------
INSERT INTO `t_api_project` VALUES ('10', '华测B2C商城', '公开课演示-误删', '2023-12-06 15:11:05');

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
