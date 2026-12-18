/*
 Navicat Premium Data Transfer

 Source Server         : 阿里云
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : 47.120.18.172:3306
 Source Schema         : chatroom

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 19/05/2024 12:13:08
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for black
-- ----------------------------
DROP TABLE IF EXISTS `black`;
CREATE TABLE `black`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `type` int(11) NOT NULL COMMENT '拉黑目标类型 1.ip 2uid',
  `target` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '拉黑目标',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_type_target`(`type`, `target`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '黑名单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for contact
-- ----------------------------
DROP TABLE IF EXISTS `contact`;
CREATE TABLE `contact`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT 'uid',
  `room_id` bigint(20) NOT NULL COMMENT '房间id',
  `read_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '阅读到的时间',
  `active_time` datetime(3) NULL DEFAULT NULL COMMENT '会话内消息最后更新的时间(只有普通会话需要维护，全员会话不需要维护)',
  `last_msg_id` bigint(20) NULL DEFAULT NULL COMMENT '会话最新消息id',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uniq_uid_room_id`(`uid`, `room_id`) USING BTREE,
  INDEX `idx_room_id_read_time`(`room_id`, `read_time`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 108 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '会话列表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of contact
-- ----------------------------
INSERT INTO `contact` VALUES (1, 20000, 1, '2024-02-02 20:50:12.788', NULL, NULL, '2024-02-02 07:21:27.709', '2024-02-02 07:24:18.529');
INSERT INTO `contact` VALUES (2, 20001, 1, '2024-03-04 16:32:28.737', NULL, NULL, '2024-02-05 07:47:50.705', '2024-03-01 23:03:15.653');
INSERT INTO `contact` VALUES (3, 20002, 1, '2024-02-05 15:45:59.544', NULL, NULL, '2024-02-05 07:54:43.716', '2024-02-05 07:54:43.716');
INSERT INTO `contact` VALUES (4, 20003, 1, '2024-03-07 10:48:27.570', NULL, NULL, '2024-02-26 09:40:32.231', '2024-03-07 10:50:01.474');
INSERT INTO `contact` VALUES (5, 20001, 2, '2024-02-29 11:11:05.033', '2024-02-26 11:28:59.712', 87, '2024-02-26 11:26:18.089', '2024-03-28 11:49:59.309');
INSERT INTO `contact` VALUES (6, 20003, 2, '2024-02-28 20:52:08.266', '2024-02-26 11:28:59.712', 87, '2024-02-26 11:26:26.400', '2024-03-28 11:49:59.309');
INSERT INTO `contact` VALUES (28, 20006, 1, '2024-03-08 10:54:43.993', NULL, NULL, '2024-03-08 09:05:23.600', '2024-03-08 10:54:44.006');
INSERT INTO `contact` VALUES (29, 20057, 3, '2024-03-08 10:23:23.102', NULL, NULL, '2024-03-08 10:13:02.706', '2024-03-08 10:23:22.653');
INSERT INTO `contact` VALUES (30, 20057, 4, '2024-03-08 10:49:55.483', NULL, NULL, '2024-03-08 10:16:24.484', '2024-03-08 10:49:55.053');
INSERT INTO `contact` VALUES (31, 20064, 1, '2024-03-09 20:38:55.887', NULL, NULL, '2024-03-09 20:35:05.943', '2024-03-09 20:38:55.945');
INSERT INTO `contact` VALUES (32, 20065, 1, '2024-03-09 20:38:55.866', NULL, NULL, '2024-03-09 20:38:38.150', '2024-03-09 20:38:55.924');
INSERT INTO `contact` VALUES (33, 1, 1, '2024-03-10 12:02:38.567', NULL, NULL, '2024-03-10 11:57:38.614', '2024-03-10 12:02:38.690');
INSERT INTO `contact` VALUES (34, 20064, 5, '2024-03-10 16:05:21.141', '2024-03-10 16:05:16.925', 175, '2024-03-10 16:05:17.661', '2024-03-10 16:05:21.204');
INSERT INTO `contact` VALUES (35, 20065, 5, '2024-03-10 16:05:24.882', '2024-03-10 16:05:16.925', 175, '2024-03-10 16:05:17.661', '2024-03-10 16:05:24.941');
INSERT INTO `contact` VALUES (36, 20066, 1, '2024-03-11 16:49:54.490', NULL, NULL, '2024-03-10 21:33:35.727', '2024-03-11 16:49:54.110');
INSERT INTO `contact` VALUES (37, 20059, 1, '2024-03-10 22:39:55.724', NULL, NULL, '2024-03-10 22:39:55.790', '2024-03-10 22:39:55.790');
INSERT INTO `contact` VALUES (38, 20067, 1, '2024-03-10 23:26:15.239', NULL, NULL, '2024-03-10 23:23:40.498', '2024-03-10 23:26:15.392');
INSERT INTO `contact` VALUES (39, 20068, 1, '2024-03-11 12:35:11.291', NULL, NULL, '2024-03-11 12:35:01.465', '2024-03-11 12:35:11.539');
INSERT INTO `contact` VALUES (40, 20069, 1, '2024-03-12 09:45:18.006', NULL, NULL, '2024-03-12 09:45:17.224', '2024-03-12 09:45:17.224');
INSERT INTO `contact` VALUES (41, 20070, 1, '2024-03-12 17:55:36.012', NULL, NULL, '2024-03-12 15:58:47.426', '2024-03-12 17:55:35.230');
INSERT INTO `contact` VALUES (42, 20072, 1, '2024-03-12 20:53:57.769', NULL, NULL, '2024-03-12 18:38:08.261', '2024-03-12 20:53:58.506');
INSERT INTO `contact` VALUES (43, 20073, 1, '2024-03-13 23:12:28.982', NULL, NULL, '2024-03-12 23:23:45.420', '2024-03-13 23:12:28.200');
INSERT INTO `contact` VALUES (44, 20074, 1, '2024-03-25 23:29:58.050', NULL, NULL, '2024-03-13 10:06:51.342', '2024-03-25 23:29:58.068');
INSERT INTO `contact` VALUES (45, 20075, 1, '2024-03-13 21:05:39.694', NULL, NULL, '2024-03-13 19:28:47.809', '2024-03-13 21:05:40.878');
INSERT INTO `contact` VALUES (46, 20076, 1, '2024-03-14 00:14:14.642', NULL, NULL, '2024-03-14 00:12:01.809', '2024-03-14 00:12:01.809');
INSERT INTO `contact` VALUES (47, 20078, 1, '2024-03-16 13:52:51.024', NULL, NULL, '2024-03-16 13:52:17.040', '2024-03-16 13:52:37.388');
INSERT INTO `contact` VALUES (48, 20080, 6, '2024-03-19 00:18:09.393', '2024-03-18 23:30:32.419', 213, '2024-03-17 03:30:32.430', '2024-03-23 09:59:03.729');
INSERT INTO `contact` VALUES (49, 20081, 6, '2024-03-18 23:43:45.795', '2024-03-18 23:30:32.419', 213, '2024-03-17 03:30:32.430', '2024-03-23 09:59:03.729');
INSERT INTO `contact` VALUES (60, 20080, 1, '2024-03-19 00:13:24.272', NULL, NULL, '2024-03-17 17:08:21.767', '2024-03-19 00:13:25.108');
INSERT INTO `contact` VALUES (61, 20081, 1, '2024-03-18 23:31:27.646', NULL, NULL, '2024-03-17 17:11:39.147', '2024-03-18 23:31:28.471');
INSERT INTO `contact` VALUES (64, 20082, 1, '2024-03-19 21:54:20.962', NULL, NULL, '2024-03-18 21:35:16.776', '2024-03-19 21:54:21.390');
INSERT INTO `contact` VALUES (77, 20086, 1, '2024-03-20 00:18:02.819', NULL, NULL, '2024-03-19 11:21:36.160', '2024-03-20 00:18:04.825');
INSERT INTO `contact` VALUES (78, 20087, 1, '2024-03-19 14:33:20.244', NULL, NULL, '2024-03-19 14:32:11.738', '2024-03-19 14:33:20.162');
INSERT INTO `contact` VALUES (79, 20088, 1, '2024-03-19 15:23:58.848', NULL, NULL, '2024-03-19 15:22:54.102', '2024-03-19 15:23:58.598');
INSERT INTO `contact` VALUES (80, 20089, 1, '2024-03-27 02:16:32.163', NULL, NULL, '2024-03-20 00:17:19.953', '2024-03-27 02:16:32.372');
INSERT INTO `contact` VALUES (81, 20090, 1, '2024-03-20 10:31:24.199', NULL, NULL, '2024-03-20 10:26:25.053', '2024-03-20 10:31:24.413');
INSERT INTO `contact` VALUES (82, 20092, 1, '2024-03-20 11:13:05.780', NULL, NULL, '2024-03-20 11:13:05.999', '2024-03-20 11:13:05.999');
INSERT INTO `contact` VALUES (83, 20091, 1, '2024-03-20 11:13:05.197', NULL, NULL, '2024-03-20 11:13:06.237', '2024-03-20 11:13:06.237');
INSERT INTO `contact` VALUES (84, 20095, 1, '2024-03-23 00:19:22.836', NULL, NULL, '2024-03-23 00:19:22.267', '2024-03-23 00:19:22.267');
INSERT INTO `contact` VALUES (93, 20096, 1, '2024-03-23 20:12:00.834', NULL, NULL, '2024-03-23 16:12:52.734', '2024-03-23 20:12:01.505');
INSERT INTO `contact` VALUES (94, 20098, 1, '2024-03-26 00:49:29.251', NULL, NULL, '2024-03-26 00:49:19.140', '2024-03-26 00:49:29.400');
INSERT INTO `contact` VALUES (95, 20099, 1, '2024-03-27 16:50:58.494', NULL, NULL, '2024-03-27 14:43:48.298', '2024-03-27 16:50:58.495');
INSERT INTO `contact` VALUES (96, 20100, 1, '2024-05-05 10:33:22.853', NULL, NULL, '2024-03-28 11:36:33.806', '2024-05-05 10:33:22.857');
INSERT INTO `contact` VALUES (101, 20101, 1, '2024-04-26 10:16:40.768', NULL, NULL, '2024-04-22 16:49:10.440', '2024-04-26 10:16:40.779');
INSERT INTO `contact` VALUES (102, 20100, 7, '2024-05-05 10:34:04.461', '2024-04-25 23:47:33.432', 275, '2024-04-25 23:46:45.870', '2024-05-05 10:34:04.515');
INSERT INTO `contact` VALUES (103, 20101, 7, '2024-04-26 10:17:13.558', '2024-04-25 23:47:33.432', 275, '2024-04-25 23:46:45.870', '2024-04-26 10:17:13.563');

-- ----------------------------
-- Table structure for group_member
-- ----------------------------
DROP TABLE IF EXISTS `group_member`;
CREATE TABLE `group_member`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `group_id` bigint(20) NOT NULL COMMENT '群组id',
  `uid` bigint(20) NOT NULL COMMENT '成员uid',
  `role` int(11) NOT NULL COMMENT '成员角色 1群主 2管理员 3普通成员',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_group_id_role`(`group_id`, `role`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群成员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of group_member
-- ----------------------------
INSERT INTO `group_member` VALUES (1, 2, 20057, 1, '2024-03-08 10:16:23.982', '2024-03-08 10:16:23.982');
INSERT INTO `group_member` VALUES (2, 2, 20006, 3, '2024-03-08 10:16:24.076', '2024-03-08 10:16:24.076');

-- ----------------------------
-- Table structure for item_config
-- ----------------------------
DROP TABLE IF EXISTS `item_config`;
CREATE TABLE `item_config`  (
  `id` bigint(20) UNSIGNED NOT NULL COMMENT 'id',
  `type` int(11) NOT NULL COMMENT '物品类型 1改名卡 2徽章',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '物品图片',
  `describe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '物品功能描述',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '功能物品配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of item_config
-- ----------------------------
INSERT INTO `item_config` VALUES (1, 1, NULL, '用户可以使用改名卡，更改自己的名字', '2023-03-25 22:27:30.511', '2024-03-27 15:50:54.941');
INSERT INTO `item_config` VALUES (2, 2, 'https://cdn-icons-png.flaticon.com/128/1533/1533913.png', '爆赞徽章，单条消息被点赞超过10次，即可获得', '2023-05-07 17:50:31.090', '2023-05-07 18:12:05.824');
INSERT INTO `item_config` VALUES (3, 2, 'https://cdn-icons-png.flaticon.com/512/6198/6198527.png ', '前10名注册的用户才能获得的专属徽章', '2023-05-07 17:50:31.100', '2024-03-27 15:50:54.975');
INSERT INTO `item_config` VALUES (4, 2, 'https://cdn-icons-png.flaticon.com/512/10232/10232583.png', '前100名注册的用户才能获得的专属徽章', '2023-05-07 17:50:31.109', '2024-03-27 15:50:54.950');
INSERT INTO `item_config` VALUES (5, 2, 'https://cdn-icons-png.flaticon.com/128/2909/2909937.png', 'MieMieSheep的专属徽章', '2023-05-07 17:50:31.109', '2024-03-27 15:50:54.959');
INSERT INTO `item_config` VALUES (6, 2, 'https://minio.mallchat.cn/mallchat/%E8%B4%A1%E7%8C%AE%E8%80%85.png', '粉丝专属徽章', '2023-05-07 17:50:31.109', '2024-03-27 15:50:54.967');

-- ----------------------------
-- Table structure for message
-- ----------------------------
DROP TABLE IF EXISTS `message`;
CREATE TABLE `message`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `room_id` bigint(20) NOT NULL COMMENT '会话表id',
  `from_uid` bigint(20) NOT NULL COMMENT '消息发送者uid',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '消息内容',
  `reply_msg_id` bigint(20) NULL DEFAULT NULL COMMENT '回复的消息内容',
  `status` int(11) NOT NULL COMMENT '消息状态 0正常 1删除',
  `gap_count` int(11) NULL DEFAULT NULL COMMENT '与回复的消息间隔多少条',
  `type` int(11) NULL DEFAULT 1 COMMENT '消息类型 1正常文本 2.撤回消息',
  `extra` json NULL COMMENT '扩展信息',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_room_id`(`room_id`) USING BTREE,
  INDEX `idx_from_uid`(`from_uid`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 286 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '消息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of message
-- ----------------------------
INSERT INTO `message` VALUES (252, 1, 20100, '22222', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 14:12:38.692', '2024-03-28 14:12:38.725');
INSERT INTO `message` VALUES (253, 1, 20100, 'hhhh', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 14:12:46.496', '2024-03-28 14:12:46.503');
INSERT INTO `message` VALUES (254, 1, 20100, 'nih ', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 14:13:10.120', '2024-03-28 14:13:10.125');
INSERT INTO `message` VALUES (255, 1, 20100, '1', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 14:13:16.416', '2024-03-28 14:13:16.418');
INSERT INTO `message` VALUES (256, 1, 20100, '2', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 14:14:22.007', '2024-03-28 14:14:22.014');
INSERT INTO `message` VALUES (257, 1, 20100, '@ChatGPT ', NULL, 0, NULL, 1, '{\"atUidList\": [10001], \"urlContentMap\": {}}', '2024-03-28 14:15:08.892', '2024-03-28 14:15:08.899');
INSERT INTO `message` VALUES (258, 1, 20100, '收拾收拾', 256, 0, 2, 1, '{\"urlContentMap\": {}}', '2024-03-28 15:44:45.210', '2024-03-28 15:44:45.220');
INSERT INTO `message` VALUES (259, 1, 20100, '***', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-28 15:45:08.641', '2024-03-28 15:45:08.645');
INSERT INTO `message` VALUES (260, 1, 20100, '7777', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-31 10:01:55.331', '2024-03-31 10:01:55.408');
INSERT INTO `message` VALUES (261, 1, 20100, '🤔', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-31 10:35:46.188', '2024-03-31 10:35:46.194');
INSERT INTO `message` VALUES (262, 1, 20100, '111', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-03-31 11:18:43.501', '2024-03-31 11:18:43.508');
INSERT INTO `message` VALUES (263, 1, 20100, '222', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:31:03.325', '2024-04-02 09:31:03.405');
INSERT INTO `message` VALUES (264, 1, 20100, '1', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:32:16.747', '2024-04-02 09:32:16.753');
INSERT INTO `message` VALUES (265, 1, 20100, '1', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:32:17.361', '2024-04-02 09:32:17.368');
INSERT INTO `message` VALUES (266, 1, 20100, '1', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:32:17.857', '2024-04-02 09:32:17.863');
INSERT INTO `message` VALUES (267, 1, 20100, '222', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:32:23.320', '2024-04-02 09:32:23.326');
INSERT INTO `message` VALUES (268, 1, 20100, 'sss ', 254, 0, 14, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:33:54.890', '2024-04-02 09:33:54.899');
INSERT INTO `message` VALUES (269, 1, 20100, '22221232', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:36:08.956', '2024-04-02 09:36:08.975');
INSERT INTO `message` VALUES (270, 1, 20100, 'sa dsa ', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:36:14.373', '2024-04-02 09:36:14.380');
INSERT INTO `message` VALUES (271, 1, 20100, '123', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-02 09:36:56.304', '2024-04-02 09:36:56.310');
INSERT INTO `message` VALUES (272, 1, 20101, '你好', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-22 16:49:10.121', '2024-04-22 16:49:10.142');
INSERT INTO `message` VALUES (273, 7, 20100, '我们已经成为好友了，开始聊天吧', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-25 23:46:45.767', '2024-04-25 23:46:45.775');
INSERT INTO `message` VALUES (274, 7, 20101, '你好', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-25 23:47:13.345', '2024-04-25 23:47:13.353');
INSERT INTO `message` VALUES (275, 7, 20100, '你好', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-04-25 23:47:33.432', '2024-04-25 23:47:33.441');
INSERT INTO `message` VALUES (276, 1, 20100, '真是麻烦死了', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 21:20:04.348', '2024-05-04 21:20:04.431');
INSERT INTO `message` VALUES (277, 1, 20100, '   💨', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 21:37:51.268', '2024-05-04 21:37:51.342');
INSERT INTO `message` VALUES (278, 1, 20100, 'll', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 21:58:11.204', '2024-05-04 21:58:11.279');
INSERT INTO `message` VALUES (279, 1, 20100, 'a ?', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 21:59:43.934', '2024-05-04 21:59:44.021');
INSERT INTO `message` VALUES (280, 1, 20100, '121212', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 22:01:15.429', '2024-05-04 22:01:15.496');
INSERT INTO `message` VALUES (281, 1, 20100, '322312***', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-04 22:17:43.895', '2024-05-04 22:17:43.975');
INSERT INTO `message` VALUES (282, 1, 20100, 'cnm', NULL, 0, NULL, 2, '{\"recall\": {\"recallUid\": 20100, \"recallTime\": 1714870793913}, \"urlContentMap\": {}}', '2024-05-05 08:59:16.907', '2024-05-05 08:59:53.919');
INSERT INTO `message` VALUES (283, 1, 20100, '***', NULL, 0, NULL, 1, '{\"urlContentMap\": {}}', '2024-05-05 08:59:58.420', '2024-05-05 08:59:58.501');
INSERT INTO `message` VALUES (284, 1, 20100, 'cnm', NULL, 0, NULL, 2, '{\"recall\": {\"recallUid\": 20100, \"recallTime\": 1714870813012}, \"urlContentMap\": {}}', '2024-05-05 09:00:08.326', '2024-05-05 09:00:13.014');
INSERT INTO `message` VALUES (285, 1, 20100, 'cnm', NULL, 0, NULL, 2, '{\"recall\": {\"recallUid\": 20100, \"recallTime\": 1714870910711}, \"urlContentMap\": {}}', '2024-05-05 09:01:45.348', '2024-05-05 09:01:50.713');

-- ----------------------------
-- Table structure for message_mark
-- ----------------------------
DROP TABLE IF EXISTS `message_mark`;
CREATE TABLE `message_mark`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `msg_id` bigint(20) NOT NULL COMMENT '消息表id',
  `uid` bigint(20) NOT NULL COMMENT '标记人uid',
  `type` int(11) NOT NULL COMMENT '标记类型 1点赞 2举报',
  `status` int(11) NOT NULL COMMENT '消息状态 0正常 1取消',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_msg_id`(`msg_id`) USING BTREE,
  INDEX `idx_uid`(`uid`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '消息标记表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of message_mark
-- ----------------------------
INSERT INTO `message_mark` VALUES (19, 253, 20100, 1, 1, '2024-03-28 14:13:25.951', '2024-04-02 09:33:49.977');
INSERT INTO `message_mark` VALUES (20, 252, 20100, 2, 0, '2024-03-28 14:20:37.884', '2024-03-28 14:20:37.884');
INSERT INTO `message_mark` VALUES (21, 258, 20100, 1, 0, '2024-03-31 10:17:11.627', '2024-03-31 10:17:13.914');

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES (1, '超级管理员', '2024-02-01 04:11:44.559', '2024-02-01 04:11:44.559');
INSERT INTO `role` VALUES (2, '群聊管理员', '2024-02-01 04:11:44.560', '2024-05-04 20:25:14.338');

-- ----------------------------
-- Table structure for room
-- ----------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `type` int(11) NOT NULL COMMENT '房间类型 1群聊 2单聊',
  `hot_flag` int(11) NULL DEFAULT 0 COMMENT '是否全员展示 0否 1是',
  `active_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '群最后消息的更新时间（热点群不需要写扩散，只更新这里）',
  `last_msg_id` bigint(20) NULL DEFAULT NULL COMMENT '会话中的最后一条消息id',
  `ext_json` json NULL COMMENT '额外信息（根据不同类型房间有不同存储的东西）',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '房间表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of room
-- ----------------------------
INSERT INTO `room` VALUES (1, 1, 1, '2024-05-05 09:01:45.348', 285, NULL, '2024-02-01 04:11:44.624', '2024-05-05 09:01:46.061');
INSERT INTO `room` VALUES (2, 2, 0, '2024-02-26 11:28:59.712', 87, NULL, '2024-02-26 11:26:15.481', '2024-03-28 11:49:59.183');
INSERT INTO `room` VALUES (3, 2, 0, '2024-03-08 10:12:40.953', NULL, NULL, '2024-03-08 10:12:40.953', '2024-03-08 10:12:40.953');
INSERT INTO `room` VALUES (4, 1, 0, '2024-03-08 10:16:23.811', NULL, NULL, '2024-03-08 10:16:23.811', '2024-03-08 10:16:23.811');
INSERT INTO `room` VALUES (5, 2, 0, '2024-03-10 16:05:16.925', 175, NULL, '2024-03-10 16:05:16.565', '2024-03-10 16:05:17.558');
INSERT INTO `room` VALUES (6, 2, 0, '2024-03-18 23:30:32.419', 213, NULL, '2024-03-17 03:30:31.180', '2024-03-23 09:59:03.676');
INSERT INTO `room` VALUES (7, 2, 0, '2024-04-25 23:47:33.432', 275, NULL, '2024-04-25 23:46:45.727', '2024-04-25 23:47:33.502');

-- ----------------------------
-- Table structure for room_friend
-- ----------------------------
DROP TABLE IF EXISTS `room_friend`;
CREATE TABLE `room_friend`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `room_id` bigint(20) NOT NULL COMMENT '房间id',
  `uid1` bigint(20) NOT NULL COMMENT 'uid1（更小的uid）',
  `uid2` bigint(20) NOT NULL COMMENT 'uid2（更大的uid）',
  `room_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '房间key由两个uid拼接，先做排序uid1_uid2',
  `status` int(11) NOT NULL COMMENT '房间状态 0正常 1禁用(删好友了禁用)',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `room_key`(`room_key`) USING BTREE,
  INDEX `idx_room_id`(`room_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '单聊房间表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of room_friend
-- ----------------------------
INSERT INTO `room_friend` VALUES (1, 2, 20001, 20003, '20001,20003', 0, '2024-02-26 11:26:15.483', '2024-02-26 11:26:15.483');
INSERT INTO `room_friend` VALUES (2, 3, 20006, 20057, '20006,20057', 0, '2024-03-08 10:12:41.040', '2024-03-08 10:12:41.040');
INSERT INTO `room_friend` VALUES (3, 5, 20064, 20065, '20064,20065', 0, '2024-03-10 16:05:16.632', '2024-03-10 16:05:16.632');
INSERT INTO `room_friend` VALUES (4, 6, 20080, 20081, '20080,20081', 1, '2024-03-17 03:30:31.277', '2024-03-19 00:18:03.402');
INSERT INTO `room_friend` VALUES (5, 7, 20100, 20101, '20100,20101', 0, '2024-04-25 23:46:45.739', '2024-04-25 23:46:45.739');

-- ----------------------------
-- Table structure for room_group
-- ----------------------------
DROP TABLE IF EXISTS `room_group`;
CREATE TABLE `room_group`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `room_id` bigint(20) NOT NULL COMMENT '房间id',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '群名称',
  `avatar` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '群头像',
  `ext_json` json NULL COMMENT '额外信息（根据不同类型房间有不同存储的东西）',
  `delete_status` int(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-正常,1-删除)',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_room_id`(`room_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '群聊房间表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of room_group
-- ----------------------------
INSERT INTO `room_group` VALUES (1, 1, '全员群', '', NULL, 0, '2024-02-01 04:11:44.625', '2024-03-31 10:05:54.748');

-- ----------------------------
-- Table structure for secure_invoke_record
-- ----------------------------
DROP TABLE IF EXISTS `secure_invoke_record`;
CREATE TABLE `secure_invoke_record`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `secure_invoke_json` json NOT NULL COMMENT '请求快照参数json',
  `status` tinyint(8) NOT NULL COMMENT '状态 1待执行 2已失败',
  `next_retry_time` datetime(3) NOT NULL COMMENT '下一次重试的时间',
  `retry_times` int(11) NOT NULL COMMENT '已经重试的次数',
  `max_retry_times` int(11) NOT NULL COMMENT '最大重试次数',
  `fail_reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '执行失败的堆栈',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_next_retry_time`(`next_retry_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 154 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '本地消息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of secure_invoke_record
-- ----------------------------
INSERT INTO `secure_invoke_record` VALUES (67, '{\"args\": \"[\\\"chat_send_msg\\\",{\\\"msgId\\\":100},100]\", \"className\": \"com.hcwh.transaction.service.MQProducer\", \"methodName\": \"sendSecureMsg\", \"parameterTypes\": \"[\\\"java.lang.String\\\",\\\"java.lang.Object\\\",\\\"java.lang.Object\\\"]\"}', 2, '2024-02-29 14:53:38.031', 0, 3, NULL, '2024-02-27 06:42:11.555', '2024-02-27 06:57:43.430');
INSERT INTO `secure_invoke_record` VALUES (68, '{\"args\": \"[\\\"chat_send_msg\\\",{\\\"msgId\\\":101},101]\", \"className\": \"com.hcwh.transaction.service.MQProducer\", \"methodName\": \"sendSecureMsg\", \"parameterTypes\": \"[\\\"java.lang.String\\\",\\\"java.lang.Object\\\",\\\"java.lang.Object\\\"]\"}', 2, '2024-03-04 16:53:33.026', 0, 3, NULL, '2024-03-01 22:53:16.990', '2024-03-01 23:08:45.299');
INSERT INTO `secure_invoke_record` VALUES (69, '{\"args\": \"[\\\"chat_send_msg\\\",{\\\"msgId\\\":102},102]\", \"className\": \"com.hcwh.transaction.service.MQProducer\", \"methodName\": \"sendSecureMsg\", \"parameterTypes\": \"[\\\"java.lang.String\\\",\\\"java.lang.Object\\\",\\\"java.lang.Object\\\"]\"}', 2, '2024-03-04 17:02:53.026', 0, 3, NULL, '2024-03-01 23:03:15.620', '2024-03-01 23:18:51.963');
INSERT INTO `secure_invoke_record` VALUES (146, '{\"args\": \"[\\\"chat_send_msg\\\",{\\\"msgId\\\":278},278]\", \"className\": \"com.sy.chatroom.transaction.service.MQProducer\", \"methodName\": \"sendSecureMsg\", \"parameterTypes\": \"[\\\"java.lang.String\\\",\\\"java.lang.Object\\\",\\\"java.lang.Object\\\"]\"}', 2, '2024-05-04 22:28:29.217', 0, 3, NULL, '2024-05-04 21:58:11.367', '2024-05-04 22:12:29.288');
INSERT INTO `secure_invoke_record` VALUES (147, '{\"args\": \"[\\\"chat_send_msg\\\",{\\\"msgId\\\":279},279]\", \"className\": \"com.sy.chatroom.transaction.service.MQProducer\", \"methodName\": \"sendSecureMsg\", \"parameterTypes\": \"[\\\"java.lang.String\\\",\\\"java.lang.Object\\\",\\\"java.lang.Object\\\"]\"}', 2, '2024-05-04 22:30:08.087', 0, 3, NULL, '2024-05-04 21:59:44.114', '2024-05-04 22:14:08.163');

-- ----------------------------
-- Table structure for sensitive_word
-- ----------------------------
DROP TABLE IF EXISTS `sensitive_word`;
CREATE TABLE `sensitive_word`  (
  `word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '敏感词'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '敏感词库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sensitive_word
-- ----------------------------
INSERT INTO `sensitive_word` VALUES ('TMD');
INSERT INTO `sensitive_word` VALUES ('tmd');
INSERT INTO `sensitive_word` VALUES ('cnm');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户头像',
  `sex` int(11) NULL DEFAULT NULL COMMENT '性别 1为男性，2为女性',
  `open_id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '微信openid用户标识',
  `active_status` int(11) NULL DEFAULT 2 COMMENT '在线状态 1在线 2离线',
  `last_opt_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '最后上下线时间',
  `ip_info` json NULL COMMENT 'ip信息',
  `item_id` bigint(20) NULL DEFAULT NULL COMMENT '佩戴的徽章id',
  `status` int(11) NULL DEFAULT 0 COMMENT '使用状态 0.正常 1拉黑',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uniq_open_id`(`open_id`) USING BTREE,
  UNIQUE INDEX `uniq_name`(`name`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE,
  INDEX `idx_active_status_last_opt_time`(`active_status`, `last_opt_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20102 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, '系统消息', 'http://mms1.baidu.com/it/u=1979830414,2984779047&fm=253&app=138&f=JPEG&fmt=auto&q=75?w=500&h=500', NULL, '0', 2, '2024-03-10 12:01:50.563', '{\"createIp\": \"127.0.0.1\", \"updateIp\": \"127.0.0.1\", \"createIpDetail\": {\"ip\": \"127.0.0.1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"127.0.0.1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2023-07-01 11:58:24.605', '2024-03-10 12:01:50.718');
INSERT INTO `user` VALUES (10001, 'ChatGPT', 'https://img1.baidu.com/it/u=3613958228,3522035000&fm=253&fmt=auto&app=120&f=JPEG?w=500&h=500', 0, '??', 2, '2023-06-29 17:03:03.357', NULL, NULL, 0, '2023-06-29 17:03:03.357', '2023-07-01 14:56:10.271');
INSERT INTO `user` VALUES (10002, 'ChatGLM2', 'http://mms1.baidu.com/it/u=1979830414,2984779047&fm=253&app=138&f=JPEG&fmt=auto&q=75?w=500&h=500', NULL, '450', 2, '2023-07-01 11:58:24.605', NULL, NULL, 0, '2023-07-01 11:58:24.605', '2023-07-01 12:02:56.900');
INSERT INTO `user` VALUES (20000, '。', 'https://thirdwx.qlogo.cn/mmopen/vi_32/UAUre8CNDfiagTiacEkJcbMRCATnMdFsEKkKRK6otKe5uGz8d8n3EPuzeP9jibP4qUKNQKlrNU5Bjt3RyI0O97ugw/132', 0, 'ob8It61znK1XgrviEzw_PgLoycm0', 2, '2024-03-11 16:49:32.916', '{\"createIp\": \"0:0:0:0:0:0:0:1\", \"updateIp\": \"127.0.0.1\", \"createIpDetail\": {\"ip\": \"0:0:0:0:0:0:0:1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"127.0.0.1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-02 06:39:15.406', '2024-03-31 09:53:11.922');
INSERT INTO `user` VALUES (20001, '奔跑的蜗牛', 'https://thirdwx.qlogo.cn/mmopen/vi_32/zf0yYs9TjfMnC34NO3ZCh3gGd7zJQgQ1a68gDdB39Tql0PIicaYvNp2zOlOcM7CQXYMsOH2EMFicoT1LODWj2WFK7aynKdyLt4sc53Ul0ptGs/132', 0, 'ob8It617IGLv60tGrhNX6FORnsa8', 2, '2024-03-12 14:37:06.380', '{\"createIp\": \"127.0.0.1\", \"updateIp\": \"192.168.1.42\", \"createIpDetail\": {\"ip\": \"127.0.0.1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.42\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-05 07:41:51.488', '2024-03-12 14:37:06.395');
INSERT INTO `user` VALUES (20002, 'H', 'https://thirdwx.qlogo.cn/mmopen/vi_32/4YJv7TPo00dicenFic5XXRahAHMQ4KK0JzicOV3Wzib1RegdBfPnwvd0WoFFsN2iaMlZBFqgF2ibUF6RnSadppCHqPyA/132', 0, 'ob8It69l_IVAMs-IA8Epolj7F_PU', 2, '2024-02-05 15:49:32.745', '{\"createIp\": \"192.168.1.11\", \"updateIp\": \"192.168.1.11\", \"createIpDetail\": {\"ip\": \"192.168.1.11\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.11\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-05 07:54:12.723', '2024-02-05 07:58:34.685');
INSERT INTO `user` VALUES (20003, '城南', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0idWkGQQ', 2, '2024-03-07 13:09:34.112', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.211', '2024-03-07 13:11:08.241');
INSERT INTO `user` VALUES (20004, '城南1', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.212', '2024-03-07 11:10:38.877');
INSERT INTO `user` VALUES (20005, '城南2', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0idWkGks', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.213', '2024-03-07 11:10:41.300');
INSERT INTO `user` VALUES (20006, 'L&Y', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0idWkGk1', 2, '2024-03-08 10:55:01.726', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"183.95.48.150\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"183.95.48.150\", \"isp\": \"联通\", \"city\": \"襄阳\", \"isp_id\": \"100026\", \"region\": \"湖北\", \"city_id\": \"420600\", \"country\": \"中国\", \"region_id\": \"420000\", \"country_id\": \"CN\"}}', NULL, 0, '2024-02-26 09:39:49.214', '2024-03-08 10:55:01.750');
INSERT INTO `user` VALUES (20007, '城南4', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0i2WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.215', '2024-03-07 11:10:46.892');
INSERT INTO `user` VALUES (20008, '城南5', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n0sdWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.216', '2024-03-07 11:10:48.890');
INSERT INTO `user` VALUES (20009, '城南6', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ58LlEVL0n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.217', '2024-03-07 11:10:50.684');
INSERT INTO `user` VALUES (20010, '城南7', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL5n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.218', '2024-03-07 11:10:52.371');
INSERT INTO `user` VALUES (20011, '城南8', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlEVL5n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.219', '2024-03-07 11:10:54.177');
INSERT INTO `user` VALUES (20012, '城南9', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.220', '2024-03-07 11:11:01.519');
INSERT INTO `user` VALUES (20013, '城南10', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs1LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.221', '2024-03-07 11:11:05.076');
INSERT INTO `user` VALUES (20014, '城南11', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlEVL4n0i9WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.222', '2024-03-07 11:11:07.034');
INSERT INTO `user` VALUES (20015, '城南12', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlEV54n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.223', '2024-03-07 11:11:10.307');
INSERT INTO `user` VALUES (20016, '城南13', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBE5s8LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.224', '2024-03-07 11:11:12.684');
INSERT INTO `user` VALUES (20017, '城南14', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8Ll5VL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.225', '2024-03-07 11:11:16.850');
INSERT INTO `user` VALUES (20018, '城南15', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ58LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.226', '2024-03-07 11:11:19.090');
INSERT INTO `user` VALUES (20019, '城南16', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ48LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.227', '2024-03-07 11:11:21.156');
INSERT INTO `user` VALUES (20020, '城南17', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ48LlEV54n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.228', '2024-03-07 11:11:26.534');
INSERT INTO `user` VALUES (20021, '城南18', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0nsidWkGQQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.211', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20022, '城南19', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0nqidWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20023, '城南20', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n1idWkGks', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20024, '城南21', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0idWkGk1', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20025, '城南22', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVn0i2WkGkQ11', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20026, '城南23', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LL0n0sdWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20027, '城南24', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZlEVL0n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20028, '城南25', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL5n0idWkGkssQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20029, '城南26', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgs8LlEVL5n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20030, '城南27', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8IBEZs8LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20031, '城南28', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'obt6zgBEZs1LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20032, '城南29', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlEVn0i9WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20033, '城南30', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LlE4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20034, '城南31', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBE5s8LlEVL0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20035, '城南32', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZs8LVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20036, '城南33', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ58LlEVL4n05WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20037, '城南34', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ48LlEVL4n02dWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20038, '城南35', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ48LlEV54n01dWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20039, '城南36', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n03dWkGQQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.211', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20040, '城南37', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n04dWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20041, '城南38', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n08dWkGks', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20042, '城南39', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n06dWkGk1', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20043, '城南40', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n072WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20044, '城南41', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ88LlEVL0n09dWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20045, '城南42', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB1Z8LlEVL0n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20046, '城南43', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB2Z88LlEVL5n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20047, '城南44', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB3Zs8LlEVL5n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-02-26 11:43:58.117');
INSERT INTO `user` VALUES (20048, '城南45', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB4Zs8LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20049, '城南46', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB5Zs1LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20050, '城南47', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB6Zs8LlEVL4n0i9WkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20051, '城南48', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB7Zs8LlEV54n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20052, '城南49', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB85s8LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20053, '城南50', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB9Zs8Ll5VL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20054, '城南51', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgB10Z58LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20055, '城南52', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ1148LlEVL4n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20056, '城南53', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Vm62ia7PA6YIeN6rW36km3n6h7ZZMIqJ8NMr33OLt8F4c5vLa5uABx3gYic7k1ZDp4RicGDnghECWV0ekTqRa15WMvoMyeiavJtg8Td23lGPtEg/132', 0, 'ob8It6zgBEZ4812LlEV54n0idWkGkQ', 2, '2024-02-28 20:52:37.410', '{\"createIp\": \"192.168.1.47\", \"updateIp\": \"192.168.1.47\", \"createIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"192.168.1.47\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}}', NULL, 0, '2024-02-26 09:39:49.210', '2024-03-03 01:36:14.369');
INSERT INTO `user` VALUES (20100, '🐏', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTKlIyD40v167TJEFM3OxpFwM5OSYHRgM4ibwFIJzGuSTfpOyGf6jJQXLYMvRKOwu5ncYgWk5o6bRdg/132', 0, 'oHfwm6bEbpUw30Lm8NFsQ6VJ3_FA', 2, '2024-05-05 11:01:51.445', '{\"createIp\": \"127.0.0.1\", \"updateIp\": \"61.242.135.234\", \"createIpDetail\": {\"ip\": \"127.0.0.1\", \"isp\": \"内网IP\", \"city\": \"内网IP\", \"isp_id\": \"local\", \"region\": \"XX\", \"city_id\": \"local\", \"country\": \"XX\", \"region_id\": \"xx\", \"country_id\": \"xx\"}, \"updateIpDetail\": {\"ip\": \"61.242.135.234\", \"isp\": \"联通\", \"city\": \"XX\", \"isp_id\": \"100026\", \"region\": \"江西\", \"city_id\": \"xx\", \"country\": \"中国\", \"region_id\": \"360000\", \"country_id\": \"CN\"}}', NULL, 0, '2024-03-28 10:47:57.087', '2024-05-05 11:01:51.464');
INSERT INTO `user` VALUES (20101, '名字过长73571', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Dn6DlptPsz7fNkwfiaOpiak37fx9DJicwOK0uR1tVicqaugDdRibfIfqKygTjQyFqzGwViacSm9zexDU5x4tAlbB5MCUNVNuwsznc8TfRZSHAhGD4/132', 0, 'oHfwm6au6CJvofY6k5jxqmxfxitk', 1, '2024-04-26 10:17:13.147', '{\"createIp\": \"119.100.90.222\", \"updateIp\": \"119.100.90.222\", \"createIpDetail\": {\"ip\": \"119.100.90.222\", \"isp\": \"电信\", \"city\": \"黄石\", \"isp_id\": \"100017\", \"region\": \"湖北\", \"city_id\": \"420200\", \"country\": \"中国\", \"region_id\": \"420000\", \"country_id\": \"CN\"}, \"updateIpDetail\": {\"ip\": \"119.100.90.222\", \"isp\": \"电信\", \"city\": \"黄石\", \"isp_id\": \"100017\", \"region\": \"湖北\", \"city_id\": \"420200\", \"country\": \"中国\", \"region_id\": \"420000\", \"country_id\": \"CN\"}}', NULL, 0, '2024-03-28 14:36:46.992', '2024-04-26 10:17:13.157');

-- ----------------------------
-- Table structure for user_apply
-- ----------------------------
DROP TABLE IF EXISTS `user_apply`;
CREATE TABLE `user_apply`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT '申请人uid',
  `type` int(11) NOT NULL COMMENT '申请类型 1加好友',
  `target_id` bigint(20) NOT NULL COMMENT '接收人uid',
  `msg` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '申请信息',
  `status` int(11) NOT NULL COMMENT '申请状态 1待审批 2同意',
  `read_status` int(11) NOT NULL COMMENT '阅读状态 1未读 2已读',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_uid_target_id`(`uid`, `target_id`) USING BTREE,
  INDEX `idx_target_id_read_status`(`target_id`, `read_status`) USING BTREE,
  INDEX `idx_target_id`(`target_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户申请表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_apply
-- ----------------------------
INSERT INTO `user_apply` VALUES (1, 20003, 1, 20001, '士大夫', 2, 2, '2024-02-26 11:26:08.309', '2024-02-26 11:26:15.465');
INSERT INTO `user_apply` VALUES (2, 20057, 1, 20001, 'halo', 1, 1, '2024-03-07 23:59:31.098', '2024-03-07 23:59:31.098');
INSERT INTO `user_apply` VALUES (3, 20006, 1, 20057, '··', 2, 2, '2024-03-08 09:06:55.673', '2024-03-08 10:12:40.672');
INSERT INTO `user_apply` VALUES (4, 20006, 1, 20001, '··', 1, 1, '2024-03-08 09:07:04.137', '2024-03-08 09:07:04.137');
INSERT INTO `user_apply` VALUES (5, 20065, 1, 20064, '111', 2, 2, '2024-03-10 16:05:06.364', '2024-03-10 16:05:16.204');
INSERT INTO `user_apply` VALUES (6, 20078, 1, 20072, 'P', 1, 1, '2024-03-16 13:59:38.856', '2024-03-16 13:59:38.856');
INSERT INTO `user_apply` VALUES (7, 20080, 1, 20065, '你好', 1, 1, '2024-03-17 03:13:15.583', '2024-03-17 03:13:15.583');
INSERT INTO `user_apply` VALUES (8, 20081, 1, 20080, '你好', 2, 2, '2024-03-17 03:14:24.662', '2024-03-17 17:07:50.245');
INSERT INTO `user_apply` VALUES (9, 20080, 1, 20081, '你好', 2, 2, '2024-03-17 03:30:22.692', '2024-03-17 03:30:30.892');
INSERT INTO `user_apply` VALUES (10, 20088, 1, 20087, '你好', 1, 1, '2024-03-19 15:35:11.636', '2024-03-19 15:35:11.636');
INSERT INTO `user_apply` VALUES (11, 20089, 1, 20065, '你好', 1, 1, '2024-03-20 00:17:46.853', '2024-03-20 00:17:46.853');
INSERT INTO `user_apply` VALUES (12, 20099, 1, 20064, '洒洒水', 1, 1, '2024-03-27 14:47:40.145', '2024-03-27 14:47:40.145');
INSERT INTO `user_apply` VALUES (13, 20101, 1, 20100, '老公', 2, 2, '2024-04-22 17:07:35.615', '2024-04-25 23:46:45.582');

-- ----------------------------
-- Table structure for user_backpack
-- ----------------------------
DROP TABLE IF EXISTS `user_backpack`;
CREATE TABLE `user_backpack`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT 'uid',
  `item_id` int(11) NOT NULL COMMENT '物品id',
  `status` int(11) NOT NULL COMMENT '使用状态 0.待使用 1已使用',
  `idempotent` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '幂等号',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uniq_idempotent`(`idempotent`) USING BTREE,
  INDEX `idx_uid`(`uid`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户背包表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_backpack
-- ----------------------------
INSERT INTO `user_backpack` VALUES (1, 20000, 1, 0, '1_1_20000', '2024-02-02 06:39:15.480', '2024-02-02 06:39:15.480');
INSERT INTO `user_backpack` VALUES (2, 20001, 1, 0, '1_1_20001', '2024-02-05 07:41:51.557', '2024-02-05 07:41:51.557');
INSERT INTO `user_backpack` VALUES (3, 20002, 1, 0, '1_1_20002', '2024-02-05 07:54:12.736', '2024-02-05 07:54:12.736');
INSERT INTO `user_backpack` VALUES (4, 20003, 1, 0, '1_1_20003', '2024-02-26 09:39:49.228', '2024-02-26 09:39:49.228');
INSERT INTO `user_backpack` VALUES (5, 20057, 1, 0, '1_1_20057', '2024-03-07 23:36:20.564', '2024-03-07 23:36:20.564');
INSERT INTO `user_backpack` VALUES (6, 20058, 1, 0, '1_1_20058', '2024-03-08 15:20:08.745', '2024-03-08 15:20:08.745');
INSERT INTO `user_backpack` VALUES (7, 20059, 1, 0, '1_1_20059', '2024-03-09 03:13:57.541', '2024-03-09 03:13:57.541');
INSERT INTO `user_backpack` VALUES (8, 20060, 1, 0, '1_1_20060', '2024-03-09 15:54:14.599', '2024-03-09 15:54:14.599');
INSERT INTO `user_backpack` VALUES (9, 20061, 1, 0, '1_1_20061', '2024-03-09 16:34:59.898', '2024-03-09 16:34:59.898');
INSERT INTO `user_backpack` VALUES (10, 20062, 1, 0, '1_1_20062', '2024-03-09 16:52:01.001', '2024-03-09 16:52:01.001');
INSERT INTO `user_backpack` VALUES (11, 20063, 1, 0, '1_1_20063', '2024-03-09 16:55:39.138', '2024-03-09 16:55:39.138');
INSERT INTO `user_backpack` VALUES (12, 20064, 1, 0, '1_1_20064', '2024-03-09 20:02:39.069', '2024-03-09 20:02:39.069');
INSERT INTO `user_backpack` VALUES (13, 20065, 1, 0, '1_1_20065', '2024-03-09 20:35:32.093', '2024-03-09 20:35:32.093');
INSERT INTO `user_backpack` VALUES (14, 20066, 1, 0, '1_1_20066', '2024-03-10 21:23:26.667', '2024-03-10 21:23:26.667');
INSERT INTO `user_backpack` VALUES (15, 20067, 1, 0, '1_1_20067', '2024-03-10 23:19:18.965', '2024-03-10 23:19:18.965');
INSERT INTO `user_backpack` VALUES (16, 20068, 1, 0, '1_1_20068', '2024-03-11 12:34:49.379', '2024-03-11 12:34:49.379');
INSERT INTO `user_backpack` VALUES (17, 20069, 1, 0, '1_1_20069', '2024-03-11 17:54:12.439', '2024-03-11 17:54:12.439');
INSERT INTO `user_backpack` VALUES (18, 20070, 1, 0, '1_1_20070', '2024-03-12 15:45:20.008', '2024-03-12 15:45:20.008');
INSERT INTO `user_backpack` VALUES (19, 20071, 1, 0, '1_1_20071', '2024-03-12 16:45:22.714', '2024-03-12 16:45:22.714');
INSERT INTO `user_backpack` VALUES (20, 20072, 1, 0, '1_1_20072', '2024-03-12 18:29:06.932', '2024-03-12 18:29:06.932');
INSERT INTO `user_backpack` VALUES (21, 20073, 1, 0, '1_1_20073', '2024-03-12 22:25:59.469', '2024-03-12 22:25:59.469');
INSERT INTO `user_backpack` VALUES (24, 20075, 1, 0, '1_1_20075', '2024-03-13 17:56:53.803', '2024-03-13 17:56:53.803');
INSERT INTO `user_backpack` VALUES (25, 20077, 1, 0, '1_1_20077', '2024-03-16 13:04:36.278', '2024-03-16 13:04:36.278');
INSERT INTO `user_backpack` VALUES (26, 20078, 1, 0, '1_1_20078', '2024-03-16 13:47:51.384', '2024-03-16 13:47:51.384');
INSERT INTO `user_backpack` VALUES (27, 20079, 1, 0, '1_1_20079', '2024-03-16 22:45:52.977', '2024-03-16 22:45:52.977');
INSERT INTO `user_backpack` VALUES (28, 20080, 1, 0, '1_1_20080', '2024-03-17 03:09:37.671', '2024-03-17 03:09:37.671');
INSERT INTO `user_backpack` VALUES (29, 20081, 1, 0, '1_1_20081', '2024-03-17 03:14:03.721', '2024-03-17 03:14:03.721');
INSERT INTO `user_backpack` VALUES (30, 20082, 1, 0, '1_1_20082', '2024-03-18 21:12:41.517', '2024-03-18 21:12:41.517');
INSERT INTO `user_backpack` VALUES (31, 20085, 1, 0, '1_1_20085', '2024-03-18 22:49:50.810', '2024-03-18 22:49:50.810');
INSERT INTO `user_backpack` VALUES (32, 20086, 1, 0, '1_1_20086', '2024-03-19 11:21:21.103', '2024-03-19 11:21:21.103');
INSERT INTO `user_backpack` VALUES (33, 20087, 1, 0, '1_1_20087', '2024-03-19 14:31:54.494', '2024-03-19 14:31:54.494');
INSERT INTO `user_backpack` VALUES (34, 20088, 1, 1, '1_1_20088', '2024-03-19 15:22:43.574', '2024-03-19 15:23:06.160');
INSERT INTO `user_backpack` VALUES (35, 20089, 1, 0, '1_1_20089', '2024-03-20 00:13:41.473', '2024-03-20 00:13:41.473');
INSERT INTO `user_backpack` VALUES (36, 20090, 1, 0, '1_1_20090', '2024-03-20 10:21:03.621', '2024-03-20 10:21:03.621');
INSERT INTO `user_backpack` VALUES (37, 20091, 1, 0, '1_1_20091', '2024-03-20 10:39:13.675', '2024-03-20 10:39:13.675');
INSERT INTO `user_backpack` VALUES (38, 20092, 1, 0, '1_1_20092', '2024-03-20 11:10:04.769', '2024-03-20 11:10:04.769');
INSERT INTO `user_backpack` VALUES (39, 20093, 1, 0, '1_1_20093', '2024-03-20 16:27:01.031', '2024-03-20 16:27:01.031');
INSERT INTO `user_backpack` VALUES (40, 20095, 1, 0, '1_1_20095', '2024-03-23 00:18:54.027', '2024-03-23 00:18:54.027');
INSERT INTO `user_backpack` VALUES (41, 20096, 1, 0, '1_1_20096', '2024-03-23 16:11:42.354', '2024-03-23 16:11:42.354');
INSERT INTO `user_backpack` VALUES (42, 20097, 1, 0, '1_1_20097', '2024-03-24 17:54:21.778', '2024-03-24 17:54:21.778');
INSERT INTO `user_backpack` VALUES (43, 20098, 1, 0, '1_1_20098', '2024-03-26 00:46:45.853', '2024-03-26 00:46:45.853');
INSERT INTO `user_backpack` VALUES (44, 20099, 1, 0, '1_1_20099', '2024-03-27 11:50:41.969', '2024-03-27 11:50:41.969');
INSERT INTO `user_backpack` VALUES (45, 20100, 1, 0, '1_1_20100', '2024-03-28 10:47:57.269', '2024-03-28 10:47:57.269');
INSERT INTO `user_backpack` VALUES (46, 20101, 1, 0, '1_1_20101', '2024-03-28 14:36:47.052', '2024-03-28 14:36:47.052');

-- ----------------------------
-- Table structure for user_emoji
-- ----------------------------
DROP TABLE IF EXISTS `user_emoji`;
CREATE TABLE `user_emoji`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT '用户表ID',
  `expression_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '表情地址',
  `delete_status` int(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-正常,1-删除)',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `IDX_USER_EMOJIS_UID`(`uid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表情包' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_emoji
-- ----------------------------
INSERT INTO `user_emoji` VALUES (1, 20001, 'http://101.33.251.36:9002/mallchat/emoji/2024-03/20001/735747fb-8575-4383-a980-d3eb5cd27f50.png', 0, '2024-03-01 22:53:13.681', '2024-03-01 22:53:13.681');

-- ----------------------------
-- Table structure for user_friend
-- ----------------------------
DROP TABLE IF EXISTS `user_friend`;
CREATE TABLE `user_friend`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT 'uid',
  `friend_uid` bigint(20) NOT NULL COMMENT '好友uid',
  `delete_status` int(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除(0-正常,1-删除)',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_uid_friend_uid`(`uid`, `friend_uid`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户联系人表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_friend
-- ----------------------------
INSERT INTO `user_friend` VALUES (1, 20001, 20003, 0, '2024-02-26 11:26:15.477', '2024-02-26 11:26:15.477');
INSERT INTO `user_friend` VALUES (2, 20003, 20001, 0, '2024-02-26 11:26:15.479', '2024-02-26 11:26:15.479');
INSERT INTO `user_friend` VALUES (3, 20057, 20006, 0, '2024-03-08 10:12:40.782', '2024-03-08 10:12:40.782');
INSERT INTO `user_friend` VALUES (4, 20006, 20057, 0, '2024-03-08 10:12:40.822', '2024-03-08 10:12:40.822');
INSERT INTO `user_friend` VALUES (5, 20064, 20065, 0, '2024-03-10 16:05:16.285', '2024-03-10 16:05:16.285');
INSERT INTO `user_friend` VALUES (6, 20065, 20064, 0, '2024-03-10 16:05:16.316', '2024-03-10 16:05:16.316');
INSERT INTO `user_friend` VALUES (7, 20081, 20080, 1, '2024-03-17 03:30:30.989', '2024-03-19 00:18:03.316');
INSERT INTO `user_friend` VALUES (8, 20080, 20081, 1, '2024-03-17 03:30:31.034', '2024-03-19 00:18:03.316');
INSERT INTO `user_friend` VALUES (9, 20080, 20081, 1, '2024-03-17 17:07:50.342', '2024-03-19 00:18:03.316');
INSERT INTO `user_friend` VALUES (10, 20081, 20080, 1, '2024-03-17 17:07:50.383', '2024-03-19 00:18:03.316');
INSERT INTO `user_friend` VALUES (11, 20100, 20101, 0, '2024-04-25 23:46:45.673', '2024-04-25 23:46:45.673');
INSERT INTO `user_friend` VALUES (12, 20101, 20100, 0, '2024-04-25 23:46:45.677', '2024-04-25 23:46:45.677');

-- ----------------------------
-- Table structure for user_role
-- ----------------------------
DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `uid` bigint(20) NOT NULL COMMENT 'uid',
  `role_id` bigint(20) NOT NULL COMMENT '角色id',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_uid`(`uid`) USING BTREE,
  INDEX `idx_role_id`(`role_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户角色关系表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_role
-- ----------------------------
INSERT INTO `user_role` VALUES (1, 20100, 1, '2024-02-02 06:45:25.301', '2024-04-26 10:22:38.238');
INSERT INTO `user_role` VALUES (2, 20101, 1, '2024-03-04 00:48:09.361', '2024-04-26 10:16:34.602');

-- ----------------------------
-- Table structure for wx_msg
-- ----------------------------
DROP TABLE IF EXISTS `wx_msg`;
CREATE TABLE `wx_msg`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `open_id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '微信openid用户标识',
  `msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户消息',
  `create_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) COMMENT '创建时间',
  `update_time` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3) COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_open_id`(`open_id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE,
  INDEX `idx_update_time`(`update_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '微信消息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wx_msg
-- ----------------------------
INSERT INTO `wx_msg` VALUES (1, 'o1qWd6EDR8gswcv1Q53nRt1GozWw', 'ww', '2024-03-19 22:52:52.569', '2024-03-19 22:52:52.569');

SET FOREIGN_KEY_CHECKS = 1;
