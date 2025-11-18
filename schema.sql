/*
 Navicat Premium Dump SQL

 Source Server         : 171.103.254.245
 Source Server Type    : MySQL
 Source Server Version : 80300 (8.3.0)
 Source Host           : 171.103.254.245:3306
 Source Schema         : learning

 Target Server Type    : MySQL
 Target Server Version : 80300 (8.3.0)
 File Encoding         : 65001

 Date: 24/10/2025 09:18:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for --station
-- ----------------------------
DROP TABLE IF EXISTS `--station`;
CREATE TABLE `--station`  (
  `Timestamp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `letlog` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `admin_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `birthday` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `id_line` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for -school_admin_2
-- ----------------------------
DROP TABLE IF EXISTS `-school_admin_2`;
CREATE TABLE `-school_admin_2`  (
  `schoolCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolShortName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `idCard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `userType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for all_school
-- ----------------------------
DROP TABLE IF EXISTS `all_school`;
CREATE TABLE `all_school`  (
  `schoolId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `schooType` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `districtId` int NULL DEFAULT NULL,
  PRIMARY KEY (`schoolId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30151 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for apiadmin
-- ----------------------------
DROP TABLE IF EXISTS `apiadmin`;
CREATE TABLE `apiadmin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงผู้จัดการระบบ openAPI',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'อีเมลของผู้จัดการ',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'รหัสผ่าน (เฉพาะบัญชี root)',
  `createdAt` datetime(6) NULL DEFAULT NULL COMMENT 'วันที่สร้างข้อมูล',
  `updatedAt` datetime(6) NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for apilist
-- ----------------------------
DROP TABLE IF EXISTS `apilist`;
CREATE TABLE `apilist`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงรายการ API',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับ',
  `api` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อ API',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รายละเอียด',
  `createdAt` datetime(6) NULL DEFAULT NULL COMMENT 'วันที่สร้างข้อมูล',
  `updatedAt` datetime(6) NULL DEFAULT NULL COMMENT 'วันที่แก้ไขข้อมูล',
  `apiuserId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for apilistuser
-- ----------------------------
DROP TABLE IF EXISTS `apilistuser`;
CREATE TABLE `apilistuser`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงรายการ API และตารางผู้ใช้งาน',
  `apiListId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงรายการ API',
  `apiUserId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงผู้ใช้งาน API',
  `status` int NULL DEFAULT NULL COMMENT 'สถานะ',
  `createdAt` datetime(6) NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime(6) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `apiUserId`(`apiUserId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for apimedia
-- ----------------------------
DROP TABLE IF EXISTS `apimedia`;
CREATE TABLE `apimedia`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงข้อม',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ไฟล์',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อไฟล์',
  `apiUserId` int NULL DEFAULT NULL COMMENT 'อ้างอิงรหัสผู้ใช้งาน API',
  `createdAt` datetime(6) NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'วันที่สร้างข้อมูล',
  `updatedAt` datetime(6) NULL DEFAULT NULL COMMENT 'วันที่แก้ไขข้อมูล',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_media_user`(`apiUserId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for apiuser
-- ----------------------------
DROP TABLE IF EXISTS `apiuser`;
CREATE TABLE `apiuser`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงผู้ใช้งาน API',
  `consumers_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง API gateway (kong api)',
  `type` enum('บุคคลทั่วไป','องค์กรหรือหน่วยงานรัฐ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ประเภทผู้ใช้งาน',
  `prefix` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'คำนำหน้า',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อ',
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'นามสกุล',
  `idcard` varchar(13) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสเลขบัตรประชาชน',
  `birth` date NULL DEFAULT NULL COMMENT 'วันเดือนปีเกิด',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อีเมล',
  `tel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'เบอร์โทรที่ติดต่อได้',
  `sysname` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ระบบที่ต้องการใช้งาน',
  `IdcardImgPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ภาพสำเนาบัตรประชาชน (บุคคลทั่วไป)',
  `affiliate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'สังกัด',
  `isCompany` int NULL DEFAULT NULL COMMENT 'เป็นตัวแทนบริษัท',
  `companyName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อบริษัท',
  `project` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'โครงการที่พัฒนา',
  `orgProject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'หน่วยงานที่รับผิดชอบโครงการ',
  `apiName` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ระบบที่ต้องการใช้งาน',
  `position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ตำแหน่ง',
  `department` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'กอง/ฝ่าย/แผนก',
  `status` enum('อนุมัติ','ไม่อนุมัติ','ยกเลิก') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'ไม่อนุมัติ' COMMENT 'สถานะ',
  `approvedDate` datetime NULL DEFAULT NULL COMMENT 'วันที่อนุมัติ',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันที่สร้างข้อมูล',
  `updatedAt` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT 'วันที่แก้ไขข้อมูล',
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ข้อมูล token',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `apilistId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for attachment
-- ----------------------------
DROP TABLE IF EXISTS `attachment`;
CREATE TABLE `attachment`  (
  `attachmentId` int NOT NULL AUTO_INCREMENT,
  `moduleId` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`attachmentId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for b1b2_req_res
-- ----------------------------
DROP TABLE IF EXISTS `b1b2_req_res`;
CREATE TABLE `b1b2_req_res`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `req_file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `res_file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `is_complete` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24921 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `bannerId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางข่าว',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'หัวข้อข่าว',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดข่าว',
  `mediaId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางไฟล์สื่อ',
  `ownerId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `startDate` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันที่เริ่มต้นการแสดงผลข่าว',
  `endDate` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันที่สิ้นสุดการแสดงผลข่าว',
  `status` enum('enable','disable') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'enable' COMMENT 'สถานะการเปิด ปิดข่าว',
  `sort` int NULL DEFAULT 0 COMMENT 'ลำดับการแสดงข่าว',
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'link เก็บสำหรับคลิกไปที่ newtab',
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`bannerId`) USING BTREE,
  UNIQUE INDEX `id`(`bannerId` ASC) USING BTREE,
  INDEX `fk_banner_media`(`mediaId` ASC) USING BTREE,
  CONSTRAINT `banner_ibfk_1` FOREIGN KEY (`mediaId`) REFERENCES `media` (`mediaId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางข่าวสารและแบนเนอร์' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for buffer
-- ----------------------------
DROP TABLE IF EXISTS `buffer`;
CREATE TABLE `buffer`  (
  `bufferId` int NOT NULL AUTO_INCREMENT,
  `mediaId` int NULL DEFAULT NULL,
  `buffer` longblob NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bufferId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for category_question
-- ----------------------------
DROP TABLE IF EXISTS `category_question`;
CREATE TABLE `category_question`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for certificate_users
-- ----------------------------
DROP TABLE IF EXISTS `certificate_users`;
CREATE TABLE `certificate_users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `no` int NULL DEFAULT NULL,
  `year` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `course_structure_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `date` datetime NULL DEFAULT NULL,
  `course_level_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57940 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for classroom
-- ----------------------------
DROP TABLE IF EXISTS `classroom`;
CREATE TABLE `classroom`  (
  `classroomId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงห้องเรียน',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงวิชา',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อห้องเรียน',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียด',
  `startDate` datetime NULL DEFAULT NULL COMMENT 'วันที่เปิดหัวเรียน',
  `endDate` datetime NULL DEFAULT NULL COMMENT 'วันที่ปิดการใช้งานห้องเรียน',
  `stationAPIId` int NULL DEFAULT NULL COMMENT 'รหัสศูนย์สอบที่ได้จาก API MOE',
  `lat` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ละติจูดศูนย์สอบ',
  `long` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ลองติจูดศูนย์สอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`classroomId`) USING BTREE,
  UNIQUE INDEX `id`(`classroomId` ASC) USING BTREE,
  INDEX `fk_classroom_subject`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `classroom_ibfk_1` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางข้อมูลห้องเรียน' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for comment_committee
-- ----------------------------
DROP TABLE IF EXISTS `comment_committee`;
CREATE TABLE `comment_committee`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `plan_manage_learning_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for content_speak
-- ----------------------------
DROP TABLE IF EXISTS `content_speak`;
CREATE TABLE `content_speak`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `soundPath` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `typeQuestionId` int NULL DEFAULT NULL,
  `courseLvId` int NULL DEFAULT NULL,
  `score` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `pinyin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'พินอิน',
  `classifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'คำลักษณนาม',
  `translation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'คำแปล',
  `sort` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1073 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_level
-- ----------------------------
DROP TABLE IF EXISTS `course_level`;
CREATE TABLE `course_level`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `courseId` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `bannerPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `videoviewall` int NULL DEFAULT NULL COMMENT 'ยอดรวมการดูวีดีโอ',
  `attendAtLeast` int NULL DEFAULT NULL COMMENT 'เข้าเรียนอย่างน้อย',
  `doExercisesPass` int NULL DEFAULT NULL COMMENT 'ทำแบบฝึกหัดผ่าน',
  `classesInOrder` int NULL DEFAULT NULL COMMENT 'เรียนเรียงตามลำดับ',
  `canDoExercises` int NULL DEFAULT NULL COMMENT 'สามารถทำแบบฝึกหัดได้เมื่อผ่านการเรียน',
  `limitEx` int NULL DEFAULT 0 COMMENT 'จำนวนข้อสอบ (แบบวัดสมรรถนะ)',
  `hasTest` int NULL DEFAULT NULL COMMENT 'มีสอบหรือไม่ (1=มี 0=ไม่มี)',
  `bannerTestPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `nameTest` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE,
  INDEX `courseId`(`courseId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_level_before
-- ----------------------------
DROP TABLE IF EXISTS `course_level_before`;
CREATE TABLE `course_level_before`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `course_level_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `course_level_before_id` int NULL DEFAULT NULL,
  `course_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 153 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_permission
-- ----------------------------
DROP TABLE IF EXISTS `course_permission`;
CREATE TABLE `course_permission`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางชื่อสิทธ์วิชา',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อวิชา',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียด',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชา' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_permission_config
-- ----------------------------
DROP TABLE IF EXISTS `course_permission_config`;
CREATE TABLE `course_permission_config`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางตั้งค่าสิทธิ์หลักสูตร',
  `coursePermissionId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางสิทธิ์หลักสูตร',
  `coursewareId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางหลักสูตร',
  `levelId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางลำดับขั้น',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `coursewareId`(`coursewareId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_permission_position
-- ----------------------------
DROP TABLE IF EXISTS `course_permission_position`;
CREATE TABLE `course_permission_position`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `coursePermissionId` int NULL DEFAULT NULL,
  `positionId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_permission_report
-- ----------------------------
DROP TABLE IF EXISTS `course_permission_report`;
CREATE TABLE `course_permission_report`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `courseId` int NOT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_permission_user
-- ----------------------------
DROP TABLE IF EXISTS `course_permission_user`;
CREATE TABLE `course_permission_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `coursePermissionId` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `expire` date NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `coursePermissionId`(`coursePermissionId` ASC) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE,
  INDEX `coursePermissionId_2`(`coursePermissionId` ASC, `userId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 372445 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_report
-- ----------------------------
DROP TABLE IF EXISTS `course_report`;
CREATE TABLE `course_report`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `idSub` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `urldoc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `isShow` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `reportSubId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_structure
-- ----------------------------
DROP TABLE IF EXISTS `course_structure`;
CREATE TABLE `course_structure`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ชื่อวิชา',
  `userId` int NULL DEFAULT NULL COMMENT 'ผู้ดูแลวิชา',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `checked` int NULL DEFAULT 1 COMMENT 'ทำข้อสอบผ่านแล้ว',
  `certDownload` int NULL DEFAULT 1 COMMENT '0 = ปิด 1 1=เปิด',
  `preExample` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `preTest` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for course_subject
-- ----------------------------
DROP TABLE IF EXISTS `course_subject`;
CREATE TABLE `course_subject`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `courseId` int NULL DEFAULT NULL,
  `levelId` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 58 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for courseware
-- ----------------------------
DROP TABLE IF EXISTS `courseware`;
CREATE TABLE `courseware`  (
  `coursewareId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`coursewareId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for district
-- ----------------------------
DROP TABLE IF EXISTS `district`;
CREATE TABLE `district`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `districtId` int NULL DEFAULT NULL,
  `officeId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `provinceId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 247 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ex
-- ----------------------------
DROP TABLE IF EXISTS `ex`;
CREATE TABLE `ex`  (
  `exId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางชุดข้อสอบ',
  `mediaId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางไฟล์สื่อ',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รายละเอียด',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'คะแนนเต็มของชุดข้อสอบ',
  `maxScore` int NULL DEFAULT NULL COMMENT 'คะแนนเต็มใน example',
  `userId` int NULL DEFAULT NULL COMMENT 'id ผู้สร้าง',
  `createdBy` enum('skill','teacher','student') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'skill' COMMENT 'สร้างโดย skill,teacher,student',
  `exCategoryId` int NULL DEFAULT NULL,
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`exId`) USING BTREE,
  UNIQUE INDEX `id`(`exId` ASC) USING BTREE,
  INDEX `fk_ex_media`(`mediaId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2396 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางข้อมูลชุดข้อสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ex_category
-- ----------------------------
DROP TABLE IF EXISTS `ex_category`;
CREATE TABLE `ex_category`  (
  `exCategoryId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`exCategoryId`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 44 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ex_detail
-- ----------------------------
DROP TABLE IF EXISTS `ex_detail`;
CREATE TABLE `ex_detail`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางการสอบ',
  `course` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'หลักสูตร',
  `level` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ระดับ',
  `score` int NULL DEFAULT NULL COMMENT 'คะแนน',
  `result` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ผลการสอบ',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงผู้สอบ',
  `position` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ตำแหน่ง',
  `class` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ช่วงชั้น',
  `learningGroup` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'กลุ่มสาระการเรียนรู้',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for ex_question
-- ----------------------------
DROP TABLE IF EXISTS `ex_question`;
CREATE TABLE `ex_question`  (
  `exQuestionId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางคำถามกับชุดข้อสอบ',
  `exId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางชุดข้อสอบ',
  `questionId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางคำถาม',
  `isComplete` enum('true','false') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'true' COMMENT 'ความสมบูรณ์ของคำถาม (ข้อมูลสมบูรณ์=true, ข้อมูลไม่สมบูรณ์=false)',
  `score` int NULL DEFAULT NULL COMMENT 'คะแนนคำถาม',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`exQuestionId`) USING BTREE,
  UNIQUE INDEX `id`(`exQuestionId` ASC) USING BTREE,
  INDEX `fk_exQuestion_question`(`questionId` ASC) USING BTREE,
  INDEX `fk_exQuestion_ex`(`exId` ASC) USING BTREE,
  CONSTRAINT `ex_question_ibfk_1` FOREIGN KEY (`exId`) REFERENCES `ex` (`exId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 15088 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางคำถามกับชุดข้อสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for executive_comments
-- ----------------------------
DROP TABLE IF EXISTS `executive_comments`;
CREATE TABLE `executive_comments`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `executive_offer_competency_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for executive_offer_competency
-- ----------------------------
DROP TABLE IF EXISTS `executive_offer_competency`;
CREATE TABLE `executive_offer_competency`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `detail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `executive_type_section_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for executive_status_offer
-- ----------------------------
DROP TABLE IF EXISTS `executive_status_offer`;
CREATE TABLE `executive_status_offer`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status_plan_manage_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for executive_type_sections
-- ----------------------------
DROP TABLE IF EXISTS `executive_type_sections`;
CREATE TABLE `executive_type_sections`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for exercise_status
-- ----------------------------
DROP TABLE IF EXISTS `exercise_status`;
CREATE TABLE `exercise_status`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `subjectId` int NULL DEFAULT NULL,
  `levelId` int NULL DEFAULT NULL,
  `exercise_pass` int NULL DEFAULT 0,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for game
-- ----------------------------
DROP TABLE IF EXISTS `game`;
CREATE TABLE `game`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `subjectName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 86 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for hcec
-- ----------------------------
DROP TABLE IF EXISTS `hcec`;
CREATE TABLE `hcec`  (
  `HCECId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางมาตรฐานการสอบ',
  `stationId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางศูนย์สอบ',
  `standardTestId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางมาตรฐานการสอบ',
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'สถานที่สอบรุปแบบ JSON',
  `registStartDate` datetime NULL DEFAULT NULL COMMENT 'วันที่เปิดลงทะเบียน',
  `registEndDate` datetime NULL DEFAULT NULL COMMENT 'วันที่ปิดลงทะเบียน',
  `testStartDate` datetime NULL DEFAULT NULL COMMENT 'วันที่เวลาที่เริ่มสอบ',
  `testEndDate` datetime NULL DEFAULT NULL COMMENT 'วันที่เวลาสิ้นสุดการสอบ',
  `maxTester` int NULL DEFAULT NULL COMMENT 'จำนวนคนที่เปิดรับสมัคร',
  `subjectMustPassed` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รหัสวิชาที่สอบ รูปแบบ JSON',
  `status` enum('registering','testing','finished') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'สถานะของผู้สมัครสอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`HCECId`) USING BTREE,
  INDEX `fk_hdrc_station`(`stationId` ASC) USING BTREE,
  CONSTRAINT `hcec_ibfk_1` FOREIGN KEY (`stationId`) REFERENCES `station` (`stationId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางมาตรฐานการสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for hcec_exam_round
-- ----------------------------
DROP TABLE IF EXISTS `hcec_exam_round`;
CREATE TABLE `hcec_exam_round`  (
  `hcecExamRoundId` int NOT NULL AUTO_INCREMENT,
  `roomName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `stationId` int NOT NULL,
  `startTime` datetime NOT NULL,
  `endTime` datetime NOT NULL,
  `maxUserAmount` int NOT NULL,
  `signUpEnable` tinyint(1) NOT NULL DEFAULT 1,
  `signUpStartDate` datetime NOT NULL,
  `signUpEndDate` datetime NOT NULL,
  `dismiss` tinyint(1) NOT NULL DEFAULT 0,
  `enable` tinyint(1) NOT NULL DEFAULT 1,
  `standardTestId` int NOT NULL,
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `cancelBeforeDay` int NOT NULL DEFAULT 0,
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `uid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`hcecExamRoundId`) USING BTREE,
  INDEX `signUpEnable`(`signUpEnable` ASC, `dismiss` ASC, `enable` ASC) USING BTREE,
  INDEX `startTime`(`startTime` ASC) USING BTREE,
  INDEX `endTime`(`endTime` ASC) USING BTREE,
  INDEX `signUpStartDate`(`signUpStartDate` ASC) USING BTREE,
  INDEX `signUpEndDate`(`signUpEndDate` ASC) USING BTREE,
  INDEX `roomName`(`roomName` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for help
-- ----------------------------
DROP TABLE IF EXISTS `help`;
CREATE TABLE `help`  (
  `helpId` int NOT NULL AUTO_INCREMENT,
  `userId` int NULL DEFAULT NULL,
  `topic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `status` enum('reply','delete') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`helpId`) USING BTREE,
  UNIQUE INDEX `id`(`helpId` ASC) USING BTREE,
  INDEX `fk_help_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `help_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for history
-- ----------------------------
DROP TABLE IF EXISTS `history`;
CREATE TABLE `history`  (
  `historyId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางประวัติการดูสื่อ',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `isDel` enum('Y','N') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT 'ลบประวัตินี้หรือไม่ (ใช่=Y, ไม่ใช่=N)',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `moduleId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางโมดูล',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `videoview` int NULL DEFAULT NULL,
  PRIMARY KEY (`historyId`) USING BTREE,
  UNIQUE INDEX `id`(`historyId` ASC) USING BTREE,
  INDEX `fk_history_user`(`userId` ASC) USING BTREE,
  INDEX `fk_history_subject`(`subjectId` ASC) USING BTREE,
  INDEX `fk_history_module`(`moduleId` ASC) USING BTREE,
  CONSTRAINT `history_ibfk_1` FOREIGN KEY (`moduleId`) REFERENCES `module` (`moduleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `history_ibfk_2` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `history_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 19340257 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางประวัติการดูสื่อ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for hsk_req_res
-- ----------------------------
DROP TABLE IF EXISTS `hsk_req_res`;
CREATE TABLE `hsk_req_res`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `req_file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `res_file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `is_complete` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 78 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for idp
-- ----------------------------
DROP TABLE IF EXISTS `idp`;
CREATE TABLE `idp`  (
  `idpId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิง idp',
  `valueId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง trm',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง user',
  `code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รหัสอ้างอิงที่เกี่ยวข้องของ trm',
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`idpId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for level
-- ----------------------------
DROP TABLE IF EXISTS `level`;
CREATE TABLE `level`  (
  `levelId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิง ขั้นชั้น',
  `coursewareId` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`levelId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for level_ex
-- ----------------------------
DROP TABLE IF EXISTS `level_ex`;
CREATE TABLE `level_ex`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `levelId` int NULL DEFAULT NULL,
  `subjectId` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ชื่อบทเรียน',
  `weightObjective` int NULL DEFAULT NULL COMMENT 'น้ำหนักข้อสอบปรนัย',
  `weightSubjective` int NULL DEFAULT NULL COMMENT 'น้ำหนักข้อสอบอัตนัย',
  `exId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 317 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for level_ex_manager
-- ----------------------------
DROP TABLE IF EXISTS `level_ex_manager`;
CREATE TABLE `level_ex_manager`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `levelId` int NULL DEFAULT NULL,
  `type` enum('objective','subjective') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ประเภท',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงผู้ใช้',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for level_score
-- ----------------------------
DROP TABLE IF EXISTS `level_score`;
CREATE TABLE `level_score`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `levelId` int NULL DEFAULT NULL,
  `score` int NULL DEFAULT NULL COMMENT 'เกณฑ์การผ่าน (%)',
  `weightObjective` int NULL DEFAULT NULL COMMENT 'น้ำหนักข้อสอบปรนัยทั้งหมด',
  `weightSubjective` int NULL DEFAULT NULL COMMENT 'น้ำหนักข้อสอบอัตนัยทั้งหมด',
  `numEx` int NULL DEFAULT NULL COMMENT 'จำนวนข้อสอบ',
  `scoreObjective` int NULL DEFAULT NULL COMMENT 'คะแนนข้อสอบปรนัย',
  `scoreSubjective` int NULL DEFAULT NULL COMMENT 'คะแนนข้อสอบอัตนัย',
  `timer` int NULL DEFAULT NULL COMMENT 'จำนวนเวลา(sec)',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for log_learning
-- ----------------------------
DROP TABLE IF EXISTS `log_learning`;
CREATE TABLE `log_learning`  (
  `logLearningId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางประวัติการเรียนรู้',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `eventType` enum('learning','testing','online','hcce') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'online' COMMENT 'ประเภทเหตุการณ์ (ดูสื่อ, ทำแบบฝึกหัด, ออนไลน์)',
  `eventTime` int NULL DEFAULT NULL COMMENT 'ระยะเวลาของเหตุการณ์ (หน่วย:วินาที)',
  `currentTime` int NULL DEFAULT 0,
  `duration` int NULL DEFAULT 0,
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `moduleId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงบทเรียน',
  `levelId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง ขั้นชั้น',
  `testingAttemps` int NULL DEFAULT NULL COMMENT 'เลขครั้งที่ของการสอบ',
  `score` int NULL DEFAULT NULL COMMENT 'คะแนนคิดเป็นเปอเซนต์',
  `startDate` datetime NULL DEFAULT NULL COMMENT 'วันเวลาที่เริ่มของเหตุการณ์',
  `endDate` datetime NULL DEFAULT NULL COMMENT 'วันเวลาที่สิ้นสุดของเหตุการณ์',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `jsonDetail` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดการสอบ',
  `stationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสศูนย์สอบ',
  `jsonPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `types` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logfile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `videoview` int NULL DEFAULT NULL COMMENT 'ยอดเข้าชม',
  PRIMARY KEY (`logLearningId`) USING BTREE,
  UNIQUE INDEX `id`(`logLearningId` ASC) USING BTREE,
  UNIQUE INDEX `userId`(`userId` ASC, `eventType` ASC, `moduleId` ASC, `startDate` ASC) USING BTREE,
  INDEX `fk_logLearning_subjectId`(`subjectId` ASC) USING BTREE,
  INDEX `fk_logLearning_module`(`moduleId` ASC) USING BTREE,
  INDEX `moduleId`(`moduleId` ASC) USING BTREE,
  INDEX `subjectId`(`subjectId` ASC) USING BTREE,
  INDEX `userId_2`(`userId` ASC, `moduleId` ASC) USING BTREE,
  INDEX `userId_3`(`userId` ASC, `moduleId` ASC, `subjectId` ASC) USING BTREE,
  CONSTRAINT `log_learning_ibfk_1` FOREIGN KEY (`moduleId`) REFERENCES `module` (`moduleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `log_learning_ibfk_2` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `log_learning_ibfk_3` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 861667339 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางประวัติการเรียนรู้' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for logfile
-- ----------------------------
DROP TABLE IF EXISTS `logfile`;
CREATE TABLE `logfile`  (
  `file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ไฟล์ log',
  `request` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `transection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `eventType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `levelId` int NULL DEFAULT NULL,
  `subjectId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไข',
  `checkSubjective` int NULL DEFAULT 0,
  `status` enum('pass','notpass') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'notpass',
  `percentScore` int NULL DEFAULT 0 COMMENT 'เปอร์เซ็นที่ต้องได้',
  `percentPassScore` int NULL DEFAULT 0 COMMENT 'เปอร์เซ็นที่ต้องผ่าน',
  `rawScore` int NULL DEFAULT NULL COMMENT 'คะแนนที่สอบได้',
  PRIMARY KEY (`file`) USING BTREE,
  INDEX `file`(`file` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for logfile_coding
-- ----------------------------
DROP TABLE IF EXISTS `logfile_coding`;
CREATE TABLE `logfile_coding`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `courseId` int NULL DEFAULT NULL,
  `log` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` int NULL DEFAULT 0,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไข',
  `userId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 873 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for manager_user
-- ----------------------------
DROP TABLE IF EXISTS `manager_user`;
CREATE TABLE `manager_user`  (
  `managerUserId` int NOT NULL AUTO_INCREMENT,
  `managerId` int NULL DEFAULT NULL COMMENT 'user id หัวหน้า',
  `userId` int NULL DEFAULT NULL COMMENT 'user id ลูกน้อง',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ความคิดเห็นจากผู้บังคับบัญชา',
  `status` enum('wait','accept','cancel') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`managerUserId`) USING BTREE,
  UNIQUE INDEX `id`(`managerUserId` ASC) USING BTREE,
  INDEX `userTang_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `manager_user_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for media
-- ----------------------------
DROP TABLE IF EXISTS `media`;
CREATE TABLE `media`  (
  `mediaId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางไฟล์สื่อ',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อไฟล์',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดไฟล์',
  `refId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตางตามคอลัมน์ refId',
  `refTable` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อตาราง',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์',
  `fileType` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'นามสกุลไฟล์',
  `mediaType` enum('cover','doc','','media','youtube') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ประเภทของไฟล์',
  `duration` int NULL DEFAULT NULL COMMENT 'วินาที',
  `organizationCode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdBy` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`mediaId`) USING BTREE,
  UNIQUE INDEX `id`(`mediaId` ASC) USING BTREE,
  INDEX `refId`(`refId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4557 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางไฟล์สื่อ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for media_module
-- ----------------------------
DROP TABLE IF EXISTS `media_module`;
CREATE TABLE `media_module`  (
  `mediaModuleId` int NOT NULL AUTO_INCREMENT,
  `organizationCode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `mediaId` int NULL DEFAULT NULL,
  `moduleId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediaModuleId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 56 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for module
-- ----------------------------
DROP TABLE IF EXISTS `module`;
CREATE TABLE `module`  (
  `moduleId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางโมดูล',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ลำดับหัวข้อแต่ละชั้นของโมดูล',
  `sort` int NULL DEFAULT 1 COMMENT 'เลขเรียงลำดับโมดูล',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อโมดูล',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดโมดูล',
  `percentExPassed` int NULL DEFAULT NULL COMMENT 'เปอร์เซนต์ที่ต้องสอบผ่าน',
  `videoId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'รหัสสตรีมมิ่งวิดีโอ',
  `learningMaxTime` int NULL DEFAULT NULL COMMENT 'ระยะเวลาการเรียน',
  `testingMaxTime` int NULL DEFAULT NULL COMMENT 'ระยะเวลาการสอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `urldoc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT 'ลิงค์ Google drive',
  PRIMARY KEY (`moduleId`) USING BTREE,
  INDEX `subjectId`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `module_ibfk_1` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 9086 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางโมดูล' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for module_ex
-- ----------------------------
DROP TABLE IF EXISTS `module_ex`;
CREATE TABLE `module_ex`  (
  `moduleExId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชาและตารางชุดข้อสอบ',
  `moduleId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `exId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางชุดข้อสอบ',
  `timer` int NULL DEFAULT 1800 COMMENT 'เวลาในการทำแบบทดสอบ (วินาที)',
  `passScore` int NULL DEFAULT 70 COMMENT 'คะแนนในการผ่านเกณฑ์ (เปอร์เซ็น)',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`moduleExId`) USING BTREE,
  UNIQUE INDEX `id`(`moduleExId` ASC) USING BTREE,
  UNIQUE INDEX `moduleId`(`moduleId` ASC, `exId` ASC) USING BTREE,
  INDEX `fk_moduelEx_ex`(`exId` ASC) USING BTREE,
  INDEX `fk_moduleEx_module`(`moduleId` ASC) USING BTREE,
  CONSTRAINT `module_ex_ibfk_1` FOREIGN KEY (`exId`) REFERENCES `ex` (`exId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `module_ex_ibfk_2` FOREIGN KEY (`moduleId`) REFERENCES `module` (`moduleId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 941 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชาและตารางชุดข้อสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for mysubject
-- ----------------------------
DROP TABLE IF EXISTS `mysubject`;
CREATE TABLE `mysubject`  (
  `userSubjectId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชาของฉัน',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `status` enum('starting','learning','learnt','tested','stdTested') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'starting' COMMENT 'สถานะการเรียนวิชา starting=เริ่มบทเรียนแล้ว, learning=กำลังเรียน, learnt=เรียนจบแล้ว, tested=สอบท้ายวิชาแล้ว, stdTested=สอบวัดมาตรฐานจากศูนย์สอบแล้ว',
  `isFinished` enum('Y','N','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT 'เรียนจบแล้วหรือไม่',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`userSubjectId`) USING BTREE,
  UNIQUE INDEX `id`(`userSubjectId` ASC) USING BTREE,
  UNIQUE INDEX `subjectId_userId`(`subjectId` ASC, `userId` ASC) USING BTREE,
  INDEX `fk_mysubject_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `mysubject_ibfk_1` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mysubject_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 16462 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชาของฉัน' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `link` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `disable` int NULL DEFAULT NULL,
  `order` int NULL DEFAULT NULL,
  `orientation` enum('portrait','landscape') CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT 'landscape',
  `flag` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for notification
-- ----------------------------
DROP TABLE IF EXISTS `notification`;
CREATE TABLE `notification`  (
  `notiId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางการแจ้งเตือน',
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ข้อความ',
  `menu` enum('subject','advice') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'เมนูที่การแจ้งเตือนอ้างถึง',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `refTable` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `refId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางตามคอลัมน์ menu',
  `isRead` tinyint(1) NULL DEFAULT 0 COMMENT '0 คือยังไม่ได้อ่าน 1 คืออ่านแล้ว',
  `refURL` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`notiId`) USING BTREE,
  UNIQUE INDEX `id`(`notiId` ASC) USING BTREE,
  INDEX `fk_notification_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `notification_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 11199 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางการแจ้งเตือน' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for office
-- ----------------------------
DROP TABLE IF EXISTS `office`;
CREATE TABLE `office`  (
  `officeId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `parentId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`officeId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 340 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for office_position
-- ----------------------------
DROP TABLE IF EXISTS `office_position`;
CREATE TABLE `office_position`  (
  `officePositionId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `officeParentId` int NULL DEFAULT NULL,
  PRIMARY KEY (`officePositionId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for organization
-- ----------------------------
DROP TABLE IF EXISTS `organization`;
CREATE TABLE `organization`  (
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `subDomain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `clsJurisdiction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`organizationCode`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for permission
-- ----------------------------
DROP TABLE IF EXISTS `permission`;
CREATE TABLE `permission`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `disable` int NOT NULL DEFAULT 1,
  `sort` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `parentId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `id`(`id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for permission_user
-- ----------------------------
DROP TABLE IF EXISTS `permission_user`;
CREATE TABLE `permission_user`  (
  `permissionUserId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางสิทธ์กับผู้ใช้งาน',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงผู้ใช้งาน',
  `permission` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดสิทธ์',
  `createdAt` datetime NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`permissionUserId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 131 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for personnel
-- ----------------------------
DROP TABLE IF EXISTS `personnel`;
CREATE TABLE `personnel`  (
  `organizationId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `personType` enum('ข้าราชการพลเรือนสามัญ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'ข้าราชการพลเรือนสามัญ',
  `positionId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `icCard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `birthdate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for plan_manage_learning
-- ----------------------------
DROP TABLE IF EXISTS `plan_manage_learning`;
CREATE TABLE `plan_manage_learning`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `detail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `type_manage_learning_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for policy_term
-- ----------------------------
DROP TABLE IF EXISTS `policy_term`;
CREATE TABLE `policy_term`  (
  `policyTermId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางนโยบายและเงื่อนไข',
  `policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'นโยบาย',
  `term` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'เงื่อนไข',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`policyTermId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางนโยบายและเงื่อนไข' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for position
-- ----------------------------
DROP TABLE IF EXISTS `position`;
CREATE TABLE `position`  (
  `positionId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อตำแหน่ง',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสตำแหน่ง',
  `org_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`positionId`) USING BTREE,
  INDEX `positionId`(`positionId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 900 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for practice
-- ----------------------------
DROP TABLE IF EXISTS `practice`;
CREATE TABLE `practice`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `mediaPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `score` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `m3u8Path` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 408 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for practice_answers
-- ----------------------------
DROP TABLE IF EXISTS `practice_answers`;
CREATE TABLE `practice_answers`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `answer` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `soundPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `mediaPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `option` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `questionId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5279 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for practice_category
-- ----------------------------
DROP TABLE IF EXISTS `practice_category`;
CREATE TABLE `practice_category`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `request` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `subjectId` int NULL DEFAULT NULL,
  `courseLevelId` int NULL DEFAULT NULL,
  `moduleId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 91 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for practice_log
-- ----------------------------
DROP TABLE IF EXISTS `practice_log`;
CREATE TABLE `practice_log`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `practiceId` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  `practiceCategoryId` int NULL DEFAULT NULL,
  `log` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `isPass` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `totalScore` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3001161 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for practice_question
-- ----------------------------
DROP TABLE IF EXISTS `practice_question`;
CREATE TABLE `practice_question`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `question` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `soundPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `mediaPath` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `practiceId` int NULL DEFAULT NULL,
  `score` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2215 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for problem
-- ----------------------------
DROP TABLE IF EXISTS `problem`;
CREATE TABLE `problem`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `file` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `courseId` int NULL DEFAULT NULL,
  `userId` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3567 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for question
-- ----------------------------
DROP TABLE IF EXISTS `question`;
CREATE TABLE `question`  (
  `questionId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางคำถาม',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ข้อความคำตอบ',
  `secondMessage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `soundPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์เสียง',
  `mediaPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์',
  `type` enum('multipleChoices','spellings','fillInTheBlanks','matchings','trueOrFalses','mathematicalEquations','openQuestions','groupQuestionSelect','groupQuestion','subjective','sorting') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ประเภทของคำถาม',
  `option` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `guidelines` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `fileQusetionPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `fileGuidelinePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `filePictureGuidelinePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `categoryQuestion` int NULL DEFAULT NULL,
  PRIMARY KEY (`questionId`) USING BTREE,
  UNIQUE INDEX `id`(`questionId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33737 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางคำถาม' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for question_answers
-- ----------------------------
DROP TABLE IF EXISTS `question_answers`;
CREATE TABLE `question_answers`  (
  `questionAnswersId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางคำถามเชิงกลุ่ม',
  `questionId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางคำถาม',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ข้อความคำตอบ',
  `soundPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์เสียง',
  `mediaPath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับของคำตอบ (ข้อที่ 1 คือคำตอบที่ถูก)',
  `option` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'กำหนดค่าคำตอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `messageQue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ข้อความคำถาม(matching)',
  `mediaPathQue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ที่อยู่ของไฟล์คำถาม(matching)',
  PRIMARY KEY (`questionAnswersId`) USING BTREE,
  UNIQUE INDEX `id`(`questionAnswersId` ASC) USING BTREE,
  INDEX `fk_questionAnswer_question`(`questionId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 58987 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางคำถามเชิงกลุ่ม' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for question_coding
-- ----------------------------
DROP TABLE IF EXISTS `question_coding`;
CREATE TABLE `question_coding`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `question` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `answer` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `code` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `hint` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `course_levelId` int NULL DEFAULT NULL,
  `path_file_question` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `path_file_hint` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 588 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `roleId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางบทบาท',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อบทบาท',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียดบทบาท',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`roleId`) USING BTREE,
  UNIQUE INDEX `id`(`roleId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางบทบาท' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for role_permission
-- ----------------------------
DROP TABLE IF EXISTS `role_permission`;
CREATE TABLE `role_permission`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `roleId` int NULL DEFAULT NULL,
  `permissionId` int NULL DEFAULT NULL,
  `create` int NULL DEFAULT NULL,
  `read` int NULL DEFAULT NULL,
  `update` int NULL DEFAULT NULL,
  `delete` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 56 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for role_user
-- ----------------------------
DROP TABLE IF EXISTS `role_user`;
CREATE TABLE `role_user`  (
  `roleUserId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางบทบาทและตารางผู้ใช้งาน',
  `roleId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางบทบาท',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`roleUserId`) USING BTREE,
  UNIQUE INDEX `id`(`roleUserId` ASC) USING BTREE,
  INDEX `fk_roleUser_role`(`roleId` ASC) USING BTREE,
  INDEX `fk_roleUser_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `role_user_ibfk_1` FOREIGN KEY (`roleId`) REFERENCES `role` (`roleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `role_user_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางบทบาทและตารางผู้ใช้งาน' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for school
-- ----------------------------
DROP TABLE IF EXISTS `school`;
CREATE TABLE `school`  (
  `schoolId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `organizeNameTha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolNameEng` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolHouseId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolHouseNumber` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolVillageNumber` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolTrok` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolSoi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolStreet` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `subdistrictName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `provinceName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `districtName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolPostcode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`schoolId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for school_admin
-- ----------------------------
DROP TABLE IF EXISTS `school_admin`;
CREATE TABLE `school_admin`  (
  `schoolAdminId` int NOT NULL AUTO_INCREMENT,
  `schoolCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `schoolShortName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `A` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `idCard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  -- `userType` enum('นายทะเบียน/ผู้รับผิดชอบข้อมูลของโรงเรียน','ผู้บริหารของโรงเรียน') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'นายทะเบียน/ผู้รับผิดชอบข้อมูลของโรงเรียน',
  `userType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`schoolAdminId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2996 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for self_learning
-- ----------------------------
DROP TABLE IF EXISTS `self_learning`;
CREATE TABLE `self_learning`  (
  `selfLearningId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางเรียนรู้ด้วยตนเอง',
  `skillId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางทักษะ',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `json` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT 'ข้อมูลการเรียนรู้ด้วยตนเองในรูปแบบ JSON',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`selfLearningId`) USING BTREE,
  UNIQUE INDEX `id`(`selfLearningId` ASC) USING BTREE,
  INDEX `fk_selfLearning_user`(`userId` ASC) USING BTREE,
  INDEX `fk_skillLearning_skill`(`skillId` ASC) USING BTREE,
  CONSTRAINT `self_learning_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `self_learning_ibfk_2` FOREIGN KEY (`skillId`) REFERENCES `skill` (`skillId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางเรียนรู้ด้วยตนเอง' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for service_token
-- ----------------------------
DROP TABLE IF EXISTS `service_token`;
CREATE TABLE `service_token`  (
  `serviceTokenId` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`serviceTokenId`) USING BTREE,
  UNIQUE INDEX `serviceTokenId`(`serviceTokenId` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for skill
-- ----------------------------
DROP TABLE IF EXISTS `skill`;
CREATE TABLE `skill`  (
  `skillId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางทักษะ',
  `skill` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'ชื่อทักษะ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`skillId`) USING BTREE,
  UNIQUE INDEX `id`(`skillId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'อ้างอิงตารางทักษะ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for standardtest
-- ----------------------------
DROP TABLE IF EXISTS `standardtest`;
CREATE TABLE `standardtest`  (
  `standardTestId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงมาตรฐานการสอบ',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อมาตรฐานการสอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT NULL COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`standardTestId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for station_admin
-- ----------------------------
DROP TABLE IF EXISTS `station_admin`;
CREATE TABLE `station_admin`  (
  `stationId` int NOT NULL,
  `userId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`stationId`, `userId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for station_standard
-- ----------------------------
DROP TABLE IF EXISTS `station_standard`;
CREATE TABLE `station_standard`  (
  `stationStandardId` int NOT NULL AUTO_INCREMENT,
  `standardTestId` int NULL DEFAULT NULL,
  `stationId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`stationStandardId`) USING BTREE,
  INDEX `fk_stationstandard_standardTest`(`standardTestId` ASC) USING BTREE,
  INDEX `fk_stationstandard_station`(`stationId` ASC) USING BTREE,
  CONSTRAINT `station_standard_ibfk_1` FOREIGN KEY (`standardTestId`) REFERENCES `standardtest` (`standardTestId`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for status_plan_learning_user
-- ----------------------------
DROP TABLE IF EXISTS `status_plan_learning_user`;
CREATE TABLE `status_plan_learning_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status_plan_manage_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for status_plan_manage
-- ----------------------------
DROP TABLE IF EXISTS `status_plan_manage`;
CREATE TABLE `status_plan_manage`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject
-- ----------------------------
DROP TABLE IF EXISTS `subject`;
CREATE TABLE `subject`  (
  `subjectId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชา',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อวิชา',
  `levelId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง ขั้นชั้น',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียด',
  `userIdCreator` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชาผู้ใช้งาน (ข้อมูลของผู้สร้างวิชา)',
  `orgcodeCreator` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสหน่วยงานของผู้สร้างวิชา',
  `isLearningOrder` enum('Y','N') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'Y' COMMENT 'เรียนบทเรียนตามลำดับหรือไม่ (ใช่=Y, ไม่=N)',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'ที่อยู่ของไฟล์ปก',
  `owner_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `subjectCategoryId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `createdBy` int NULL DEFAULT NULL,
  `countUnit` int NULL DEFAULT NULL COMMENT 'หน่วยกิตวิชา',
  `isPublic` tinyint(1) NULL DEFAULT 1,
  `typeSubject` enum('local','foreigner') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'local' COMMENT 'ประเภทของหลักสูตร (local = ภายในระบบ , foreigner = ภายนอกระบบ )',
  `isHaveFile` enum('Y','N') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT 'ใช้เช็ค foreigner ว่าอัพไฟล์รึยัง',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับ',
  `timeLearn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'จำนวนชั่วโมง',
  PRIMARY KEY (`subjectId`) USING BTREE,
  INDEX `isPublic`(`isPublic` ASC) USING BTREE,
  INDEX `subjectId`(`subjectId` ASC) USING BTREE,
  INDEX `levelId`(`levelId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1076 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชา' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_category
-- ----------------------------
DROP TABLE IF EXISTS `subject_category`;
CREATE TABLE `subject_category`  (
  `subjectCategoryId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`subjectCategoryId`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_ex
-- ----------------------------
DROP TABLE IF EXISTS `subject_ex`;
CREATE TABLE `subject_ex`  (
  `subjectExId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชาและชุดข้อสอบ',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `exId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางชุดข้อสอบ',
  `timer` int NULL DEFAULT 1800 COMMENT 'เวลาในการทำแบบทดสอบ (วินาที)',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `passScore` int NULL DEFAULT 70 COMMENT 'คะแนนในการผ่านเกณฑ์ (เปอร์เซ็น)',
  PRIMARY KEY (`subjectExId`) USING BTREE,
  UNIQUE INDEX `id`(`subjectExId` ASC) USING BTREE,
  UNIQUE INDEX `subjectId`(`subjectId` ASC, `exId` ASC) USING BTREE,
  INDEX `fk_subjectEx_ex`(`exId` ASC) USING BTREE,
  INDEX `fk_subjectEx_subject`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `subject_ex_ibfk_1` FOREIGN KEY (`exId`) REFERENCES `ex` (`exId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `subject_ex_ibfk_2` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 396 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชาและชุดข้อสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_ex_pretest
-- ----------------------------
DROP TABLE IF EXISTS `subject_ex_pretest`;
CREATE TABLE `subject_ex_pretest`  (
  `subjectExId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชาและชุดข้อสอบ',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางวิชา',
  `exId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางชุดข้อสอบ',
  `timer` int NULL DEFAULT 1800 COMMENT 'เวลาในการทำแบบทดสอบ (วินาที)',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `passScore` int NULL DEFAULT 70 COMMENT 'คะแนนในการผ่านเกณฑ์ (เปอร์เซ็น)',
  PRIMARY KEY (`subjectExId`) USING BTREE,
  UNIQUE INDEX `id`(`subjectExId` ASC) USING BTREE,
  UNIQUE INDEX `subjectId`(`subjectId` ASC, `exId` ASC) USING BTREE,
  INDEX `fk_subjectEx_ex`(`exId` ASC) USING BTREE,
  INDEX `fk_subjectEx_subject`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `subject_ex_pretest_ibfk_1` FOREIGN KEY (`exId`) REFERENCES `ex` (`exId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `subject_ex_pretest_ibfk_2` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 364 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชาและชุดข้อสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_hcec
-- ----------------------------
DROP TABLE IF EXISTS `subject_hcec`;
CREATE TABLE `subject_hcec`  (
  `subjectHCECId` int NOT NULL AUTO_INCREMENT,
  `subjectId` int NULL DEFAULT NULL,
  `hcecId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`subjectHCECId`) USING BTREE,
  UNIQUE INDEX `id`(`subjectHCECId` ASC) USING BTREE,
  INDEX `subjectHRDC_HRDC`(`hcecId` ASC) USING BTREE,
  INDEX `subjectHRDC_subject`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `subject_hcec_ibfk_1` FOREIGN KEY (`hcecId`) REFERENCES `hcec` (`HCECId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `subject_hcec_ibfk_2` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_typeuser
-- ----------------------------
DROP TABLE IF EXISTS `subject_typeuser`;
CREATE TABLE `subject_typeuser`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `subjectId` int NULL DEFAULT NULL,
  `typeUser` enum('obec','onec','opse','ovec') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `subjectType` enum('แนะนำ','บังคับ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime(6) NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updatedAt` datetime(6) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for subject_user
-- ----------------------------
DROP TABLE IF EXISTS `subject_user`;
CREATE TABLE `subject_user`  (
  `subjectUserId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางวิชาบังคับและแนะนำ',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อ',
  `positionId` int NULL DEFAULT NULL COMMENT 'รหัสตำแหน่ง',
  `subjectId` int NULL DEFAULT NULL COMMENT 'รหัสตารางวิชา',
  `subjectType` enum('บังคับ','แนะนำ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'บังคับ' COMMENT 'ประเภทของวิชา',
  `TRN_TEACHER_ACADEMIC_LEVEL_CODE` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`subjectUserId`) USING BTREE,
  UNIQUE INDEX `id`(`subjectUserId` ASC) USING BTREE,
  UNIQUE INDEX `subjectId`(`subjectId` ASC, `TRN_TEACHER_ACADEMIC_LEVEL_CODE` ASC) USING BTREE,
  UNIQUE INDEX `positionId_2`(`positionId` ASC, `subjectId` ASC, `TRN_TEACHER_ACADEMIC_LEVEL_CODE` ASC) USING BTREE,
  INDEX `fk_subjectuser_subject`(`subjectId` ASC) USING BTREE,
  CONSTRAINT `subject_user_ibfk_1` FOREIGN KEY (`subjectId`) REFERENCES `subject` (`subjectId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 84360 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางวิชาบังคับและแนะนำ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_areas
-- ----------------------------
DROP TABLE IF EXISTS `sys_areas`;
CREATE TABLE `sys_areas`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jurisdiction_id` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `current_area_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `areas_jurisdiction_id_foreign`(`jurisdiction_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_grades
-- ----------------------------
DROP TABLE IF EXISTS `sys_grades`;
CREATE TABLE `sys_grades`  (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_schools
-- ----------------------------
DROP TABLE IF EXISTS `sys_schools`;
CREATE TABLE `sys_schools`  (
  `id` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `jurisdiction_id` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `area_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ou_path` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `name_th` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_en` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ministry` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `current_school_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `platform_learning` enum('GOOGLE','MICROSOFT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `house_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `house_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `village_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `trok` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `soi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `street` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `subdistrict_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `province_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `district_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `postcode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `num_teacher` int NULL DEFAULT NULL,
  `num_student` int NULL DEFAULT NULL,
  `num_class` int NULL DEFAULT NULL,
  `num_level` int NULL DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT NULL,
  `updatedAt` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `schools_jurisdiction_id_foreign`(`jurisdiction_id` ASC) USING BTREE,
  INDEX `schools_ou_path_index`(`ou_path` ASC) USING BTREE,
  INDEX `schools_name_th_index`(`name_th` ASC) USING BTREE,
  INDEX `schools_area_id_foreign`(`area_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_subjects
-- ----------------------------
DROP TABLE IF EXISTS `sys_subjects`;
CREATE TABLE `sys_subjects`  (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `teacherJurisdictionId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `organizeNameTha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `teacherSchoolId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `currentSchoolName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `teacherPersonId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `firstname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `birthdate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `teacherAcademicLevelCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `educationLevelName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for teacher_education
-- ----------------------------
DROP TABLE IF EXISTS `teacher_education`;
CREATE TABLE `teacher_education`  (
  `teacherEducationId` int NOT NULL AUTO_INCREMENT,
  `TRN_TEACHER_ACADEMIC_LEVEL_CODE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `EDUCATION_LEVEL_NAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` enum('enable','disable') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'enable' COMMENT 'สถานะการเปิด ปิดตำแหน่ง',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `org_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'อ้างอิงสังกัด',
  PRIMARY KEY (`teacherEducationId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm
-- ----------------------------
DROP TABLE IF EXISTS `trm`;
CREATE TABLE `trm`  (
  `trmId` int NOT NULL AUTO_INCREMENT,
  `typeId` int NULL DEFAULT NULL,
  `positionId` int NULL DEFAULT NULL,
  `rankId` int NULL DEFAULT NULL,
  `year` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`trmId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_col
-- ----------------------------
DROP TABLE IF EXISTS `trm_col`;
CREATE TABLE `trm_col`  (
  `colId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงคอลัมน์',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อ คอลัมน์',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับ คอลัมน์',
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`colId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_courseware
-- ----------------------------
DROP TABLE IF EXISTS `trm_courseware`;
CREATE TABLE `trm_courseware`  (
  `trmCoursewareId` int NOT NULL AUTO_INCREMENT,
  `coursewareId` int NULL DEFAULT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`trmCoursewareId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_position
-- ----------------------------
DROP TABLE IF EXISTS `trm_position`;
CREATE TABLE `trm_position`  (
  `positionId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `typeId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`positionId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_rank
-- ----------------------------
DROP TABLE IF EXISTS `trm_rank`;
CREATE TABLE `trm_rank`  (
  `rankId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `typeId` int NULL DEFAULT NULL,
  `positionId` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`rankId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_subject
-- ----------------------------
DROP TABLE IF EXISTS `trm_subject`;
CREATE TABLE `trm_subject`  (
  `trmSubjectId` int NOT NULL AUTO_INCREMENT,
  `coursewareId` int NULL DEFAULT NULL COMMENT 'อ้างอิง trm_value',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับ วิชา',
  `subjectId` int NULL DEFAULT NULL COMMENT 'อ้างอิง subject',
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`trmSubjectId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 128 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_type
-- ----------------------------
DROP TABLE IF EXISTS `trm_type`;
CREATE TABLE `trm_type`  (
  `typeId` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`typeId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for trm_value
-- ----------------------------
DROP TABLE IF EXISTS `trm_value`;
CREATE TABLE `trm_value`  (
  `valueId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงข้อมูล trm',
  `colId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงคอลัมน์',
  `parent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงการเชื่อมโยงข้อมูล trm',
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ข้อมูล trm',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงองค์กร',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'รายละเอียด',
  `orgId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงการ sync',
  `sort` int NULL DEFAULT NULL COMMENT 'ลำดับข้อมูล trm',
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `coursewareId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิง',
  `readonly` int NULL DEFAULT 0,
  PRIMARY KEY (`valueId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1470 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for type_plan_manage_learning
-- ----------------------------
DROP TABLE IF EXISTS `type_plan_manage_learning`;
CREATE TABLE `type_plan_manage_learning`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `userId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `idCard` varchar(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'เลขบัตรประชาชน',
  `prefix` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `middlename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ชื่อ',
  `lastname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'นามสกุล',
  `prefixEN` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `nameEN` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lastnameEN` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'อีเมล',
  `password` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'รหัสผ่านที่ถูกเข้ารหัส',
  `tel` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'เบอร์โทรศัพท์',
  `birthDate` datetime NULL DEFAULT NULL COMMENT 'วันเกิด',
  `TRN_TEACHER_ACADEMIC_LEVEL_CODE` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสตำแหน่งครู',
  `positionId` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสตำแหน่ง',
  `userType` enum('นักเรียน','ครู','ข้าราชการ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ประเภทของผู้ใช้งาน',
  `googleId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `geolocation` varchar(255) NULL,
  `schoolId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `organizationCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `verify` int NULL DEFAULT 0,
  `ability` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `jurisdiction_id` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงสังกัด',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  `idVit` int NULL DEFAULT NULL,
  `idOffice` int NULL DEFAULT NULL,
  `otherOffice` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `idOfficePosition` int NULL DEFAULT NULL,
  `otherOfficePosition` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `areaOfficeType` int NULL DEFAULT NULL,
  `idSchoolNew` int NULL DEFAULT NULL,
  `districtId` int NULL DEFAULT NULL,
  `userClassId` int NULL DEFAULT NULL,
  `classroom` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`userId`) USING BTREE,
  UNIQUE INDEX `id`(`userId` ASC) USING BTREE,
  UNIQUE INDEX `idCard`(`idCard` ASC) USING BTREE,
  INDEX `email`(`email` ASC) USING BTREE,
  INDEX `userId`(`userId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 248800 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางผู้ใช้งาน' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_classroom
-- ----------------------------
DROP TABLE IF EXISTS `user_classroom`;
CREATE TABLE `user_classroom`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `officeId` int NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_hcec
-- ----------------------------
DROP TABLE IF EXISTS `user_hcec`;
CREATE TABLE `user_hcec`  (
  `userHCECId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางผู้สมัครสอบ',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `HCECId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางมาตรฐานการสอบ',
  `noRoom` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'เลขห้องสอบ',
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'หมายเหตุ',
  `status` enum('มีสิทธิ์สอบ','ไม่มีสิทธิ์สอบ','ไม่ผ่าน','ผ่าน','disable') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'ไม่มีสิทธิ์สอบ' COMMENT 'สถานะผู้สมัคร',
  `log` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'เก็บการเปลี่ยนแปลงข้อมูลการสอบ',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`userHCECId`) USING BTREE,
  UNIQUE INDEX `id`(`userHCECId` ASC) USING BTREE,
  INDEX `fk_userHRDC_userId`(`userId` ASC) USING BTREE,
  CONSTRAINT `user_hcec_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 88 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางผู้สมัครสอบ' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_module
-- ----------------------------
DROP TABLE IF EXISTS `user_module`;
CREATE TABLE `user_module`  (
  `userModuleId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางการเรียนวิชาของผู้สมัคร',
  `moduleId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางโมดูล',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `status` enum('learning','learnt') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'learning' COMMENT 'สถานะการเรียน',
  `score` decimal(10, 2) NULL DEFAULT NULL COMMENT 'คะแนน',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`userModuleId`) USING BTREE,
  UNIQUE INDEX `id`(`userModuleId` ASC) USING BTREE,
  UNIQUE INDEX `moduleId`(`moduleId` ASC, `userId` ASC) USING BTREE,
  INDEX `fk_userModule_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `user_module_ibfk_1` FOREIGN KEY (`moduleId`) REFERENCES `module` (`moduleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `user_module_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 30377465 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางการเรียนวิชาของผู้สมัคร' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_position
-- ----------------------------
DROP TABLE IF EXISTS `user_position`;
CREATE TABLE `user_position`  (
  `id` char(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  `sort` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_tang
-- ----------------------------
DROP TABLE IF EXISTS `user_tang`;
CREATE TABLE `user_tang`  (
  `userTangId` int NOT NULL,
  `userId` int NULL DEFAULT NULL,
  `tang` enum('OBEC','OVEC','OPSE') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`userTangId`) USING BTREE,
  UNIQUE INDEX `id`(`userTangId` ASC) USING BTREE,
  INDEX `userTang_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `user_tang_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_teaching
-- ----------------------------
DROP TABLE IF EXISTS `user_teaching`;
CREATE TABLE `user_teaching`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `subject_id` int NULL DEFAULT NULL,
  `grade_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 124042 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_teaching_copy1
-- ----------------------------
DROP TABLE IF EXISTS `user_teaching_copy1`;
CREATE TABLE `user_teaching_copy1`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `subject_id` int NULL DEFAULT NULL,
  `grade_id` int NULL DEFAULT NULL,
  `createdAt` datetime NULL DEFAULT NULL,
  `updatedAt` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for user_teaching_old
-- ----------------------------
DROP TABLE IF EXISTS `user_teaching_old`;
CREATE TABLE `user_teaching_old`  (
  `userTeachingId` int NOT NULL AUTO_INCREMENT COMMENT 'รหัสอ้างอิงตารางข้อมูลการสอนของครู',
  `subjectTeachingCode` enum('ภาษาไทย','คณิตศาสตร์','วิทยาศาสตร์','สังคมศึกษา ศาสนา และวัฒนธรรม','สุขศึกษาและพลศึกษา','ศิลปะ','การงานอาชีพและเทคโนโลยี','ภาษาต่างประเทศ') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสวิชาการสอน',
  `GradeTeachingCode` enum('ป1','ป2','ป3','ป4','ป5','ป6','ม1','ม2','ม3','ม4','ม5','ม6','อ1','อ2','อ3','','เตรียมอนุบาล') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'รหัสระดับชั้นการสอน',
  `userId` int NULL DEFAULT NULL COMMENT 'รหัสอ้างอิงตารางผู้ใช้งาน',
  `createdAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกสร้าง',
  `updatedAt` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันและเวลาที่ข้อมูลถูกแก้ไขล่าสุด',
  PRIMARY KEY (`userTeachingId`) USING BTREE,
  UNIQUE INDEX `id`(`userTeachingId` ASC) USING BTREE,
  INDEX `fk_userTeaching_user`(`userId` ASC) USING BTREE,
  CONSTRAINT `user_teaching_old_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 857 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'ตารางข้อมูลการสอนของครู' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
