/*
 careertrace 厦门岗位种子数据（INSERT-only 增量脚本）
 生成时间：2026-12-18
 说明：
   1. 本脚本在原库 7 家公司、7 条岗位、标签字典 101-117 / 201-208 基础上增量补充，
      不改动既有 1-7 号岗位、公司与记忆数据；新增 ID 均显式指定，避免自增主键冲突。
   2. 岗位 JD、薪资区间、公司类型与规模参考 2026 年 12 月厦门公开招聘信息整理，
      仅用于本地项目测试；岗位为演示种子数据，不代表实时在招状态，正式展示前请以招聘平台为准。
   3. 适配表结构：companies / jobs / job_tags / tags / tag_aliases。
   4. 执行方式：在 careertrace 库中直接执行本脚本即可；若重复执行导致主键冲突，
      可先清理本脚本新增的 ID 区间：companies 7-12、jobs 8-19、tags 118、tag_aliases 50-52。
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 新增位置标签：厦门
-- ----------------------------
INSERT INTO `tags` VALUES (118, '厦门', 'xiamen', 'location', 1, '2026-12-18 17:11:00');

INSERT INTO `tag_aliases` VALUES (50, 118, '厦门', 'xiamen', '2026-12-18 17:11:00');
INSERT INTO `tag_aliases` VALUES (51, 118, '厦门工作', 'xiamen_gong_zuo', '2026-12-18 17:11:00');
INSERT INTO `tag_aliases` VALUES (52, 118, '留在厦门', 'liu_zai_xiamen', '2026-12-18 17:11:00');

-- ----------------------------
-- 2. 新增厦门公司（ID 7-12）
-- ----------------------------
INSERT INTO `companies` VALUES (7,  'manual_c_07', '美图公司',                       '互联网',       '1000-9999人', '已上市', '2026-12-18 17:11:00');
INSERT INTO `companies` VALUES (8,  'manual_c_08', '四三九九',                       '游戏/互联网',  '1000-9999人', '未融资', '2026-12-18 17:11:00');
INSERT INTO `companies` VALUES (9,  'manual_c_09', '厦门步云信息科技有限公司',       '互联网',       '20-99人',     '未融资', '2026-12-18 17:11:00');
INSERT INTO `companies` VALUES (10, 'manual_c_10', '厦门海实科技有限公司',           '软件/IT服务',  '100-499人',   '未融资', '2026-12-18 17:11:00');
INSERT INTO `companies` VALUES (11, 'manual_c_11', '用友网络厦门分公司',             '软件/IT服务',  '10000人以上', '已上市', '2026-12-18 17:11:00');
INSERT INTO `companies` VALUES (12, 'manual_c_12', '海通安恒科技股份有限公司',       '软件/IT服务',  '500-999人',   'B轮',    '2026-12-18 17:11:00');

-- ----------------------------
-- 3. 新增厦门岗位（ID 8-19，薪资单位 K）
-- ----------------------------
INSERT INTO `jobs` VALUES (8,  'manual_xm_01', 'manual', 11, 'Java 开发实习生',          '厦门', 2,  3,  '参与公司系统的需求调研、设计、开发及维护；根据业务需求和开发规范协助完成编码、测试并编写相关文档；熟悉 Java 语言，了解 Spring、MyBatis 等常用开发框架；了解 HTML、CSS、JavaScript、Vue 等前端技术；本科及以上，2027/2028 届计算机相关专业，可保证实习时间。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (9,  'manual_xm_02', 'manual', 9,  '应届 Java 开发工程师',     '厦门', 5,  8,  '参与后端 Java 项目开发、代码编写与功能迭代，配合团队完成业务需求落地；协助完成接口调试、数据对接、日常 Bug 修复与系统维护；配合产品、测试完成需求评审、功能测试与上线部署；熟悉 Java、Spring、MySQL，了解 SpringCloud；统招本科，基础扎实可带教。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (10, 'manual_xm_03', 'manual', 10, 'Java 开发工程师（应届）',   '厦门', 6,  8,  '辅助项目开发，按任务分配按时按质完成相应应用模块；根据需要修改并完善项目功能，协助处理日常技术支持；熟悉 Java、MySQL、Redis、Spring；理工类本科，可到岗实习并转正。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (11, 'manual_xm_04', 'manual', 12, 'Java 开发工程师（中高级）', '厦门', 14, 18, '负责 ERP/OMS 方向业务系统开发；技术栈 Spring Cloud Alibaba、Spring Boot、Nacos、Dubbo；熟悉分布式锁、分布式事务（Seata、Redisson 等）；Redis、消息队列在项目中实际使用过；掌握 MySQL/Oracle 与 SQL 优化；3-7 年经验，统招本科及以上。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (12, 'manual_xm_05', 'manual', 7,  '后端研发工程师（Java 方向）','厦门', 15, 25, '负责核心业务系统的设计、开发与维护；参与架构优化、性能调优与稳定性建设；理解高并发、高可用、幂等、事务一致性与异步消息；熟悉 Java、Spring Boot、MySQL、Redis，了解消息队列与分布式系统；本科及以上，3 年以上后端经验。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (13, 'manual_xm_06', 'manual', 8,  '后端开发工程师（游戏业务）','厦门', 12, 20, '负责游戏服务端业务功能开发与维护；参与接口设计与数据存储优化；熟悉 Java、Spring Boot、MySQL、Redis；了解消息队列与高并发场景；1-3 年后端开发经验，本科优先。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (14, 'manual_xm_07', 'manual', 8,  'App 测试工程师',           '厦门', 5,  8,  '负责 App 功能测试、回归测试与接口测试；协助梳理测试用例并跟踪缺陷闭环；本科及以上，1 年以上测试经验；会使用 Python/Java 编写测试脚本者加分。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (15, 'manual_xm_08', 'manual', 7,  '前端开发工程师（Vue）',    '厦门', 10, 18, '负责业务页面开发与交互实现；熟悉 Vue3、TypeScript、Element Plus，能与后端完成接口联调；理解前端工程化与常见兼容性问题；1-3 年前端开发经验，本科及以上。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (16, 'manual_xm_09', 'manual', 10, 'Java 开发实习生',          '厦门', 3,  4,  '跟随带教参与业务模块开发与代码规范学习；协助完成接口调试与问题修复；熟悉 Java、Spring Boot、MySQL 基础；在校可连续实习 3 个月以上。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (17, 'manual_xm_10', 'manual', 9,  '全栈开发工程师（Java+Vue）','厦门', 8,  12, '参与前后端协作开发，完成 Java 后端接口与 Vue 页面实现；负责 MySQL 表结构设计与联调；熟悉 Java、Spring Boot、MySQL、Vue；1-3 年经验，具备基础系统设计意识。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (18, 'manual_xm_11', 'manual', 11, '实施开发顾问（Java 方向）','厦门', 8,  12, '参与客户需求调研与系统二次开发；负责报表、接口对接与实施支持；熟悉 Java、MySQL，具备良好沟通与文档能力；本科及以上，可接受本地客户现场支持。', 1, '2026-12-18 17:11:00');
INSERT INTO `jobs` VALUES (19, 'manual_xm_12', 'manual', 12, '初级 Java 开发',           '厦门', 8,  12, '负责业务模块开发、单元测试与技术文档编写；参与代码评审与缺陷修复；熟悉 Java、Spring Boot、MySQL、Redis；本科及以上，1 年以内经验可培养。', 1, '2026-12-18 17:11:00');

-- ----------------------------
-- 4. 岗位 ↔ 标签关联
--    weight：1.00 必备 / 0.50 加分；required_level：3 熟练 / 2 了解 / 0 不分级
-- ----------------------------

-- 8 用友 Java 实习：Java/Spring/MySQL 必备，前端加分
INSERT INTO `job_tags` VALUES (8, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (8, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (8, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (8, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (8, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (8, 208, 0.50, 2, '2026-12-18 17:11:00');

-- 9 步云 应届 Java
INSERT INTO `job_tags` VALUES (9, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 203, 0.50, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (9, 207, 0.50, 2, '2026-12-18 17:11:00');

-- 10 海实 Java 应届
INSERT INTO `job_tags` VALUES (10, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (10, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (10, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (10, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (10, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (10, 203, 1.00, 2, '2026-12-18 17:11:00');

-- 11 海通安恒 中高级 Java
INSERT INTO `job_tags` VALUES (11, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 113, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 202, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 203, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 206, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (11, 207, 0.50, 2, '2026-12-18 17:11:00');

-- 12 美图 后端 Java
INSERT INTO `job_tags` VALUES (12, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 113, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 202, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 203, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 206, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (12, 205, 0.50, 2, '2026-12-18 17:11:00');

-- 13 4399 游戏后端
INSERT INTO `job_tags` VALUES (13, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (13, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (13, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (13, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (13, 203, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (13, 206, 0.50, 2, '2026-12-18 17:11:00');

-- 14 4399 App 测试
INSERT INTO `job_tags` VALUES (14, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (14, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (14, 207, 0.50, 2, '2026-12-18 17:11:00');

-- 15 美图 前端 Vue
INSERT INTO `job_tags` VALUES (15, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (15, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (15, 208, 1.00, 3, '2026-12-18 17:11:00');

-- 16 海实 Java 实习
INSERT INTO `job_tags` VALUES (16, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (16, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (16, 204, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (16, 202, 1.00, 2, '2026-12-18 17:11:00');

-- 17 步云 全栈
INSERT INTO `job_tags` VALUES (17, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (17, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (17, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (17, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (17, 208, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (17, 206, 0.50, 2, '2026-12-18 17:11:00');

-- 18 用友 实施开发顾问
INSERT INTO `job_tags` VALUES (18, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (18, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (18, 201, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (18, 202, 1.00, 2, '2026-12-18 17:11:00');

-- 19 海通安恒 初级 Java
INSERT INTO `job_tags` VALUES (19, 118, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (19, 112, 1.00, 0, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (19, 201, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (19, 204, 1.00, 3, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (19, 202, 1.00, 2, '2026-12-18 17:11:00');
INSERT INTO `job_tags` VALUES (19, 203, 1.00, 2, '2026-12-18 17:11:00');

SET FOREIGN_KEY_CHECKS = 1;
