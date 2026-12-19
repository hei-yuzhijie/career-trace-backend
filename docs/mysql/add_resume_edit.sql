-- =====================================================
-- 简历句子级修改功能（对已有库执行一次）
-- =====================================================
USE careertrace;

ALTER TABLE resumes
    ADD COLUMN edited_text MEDIUMTEXT NULL COMMENT '用户确认修改后的简历文本'
    AFTER text_content;

CREATE TABLE IF NOT EXISTS resume_edit_suggestions (
    id             BIGINT      NOT NULL AUTO_INCREMENT,
    resume_id      BIGINT      NOT NULL,
    user_id        BIGINT      NOT NULL,
    original_text  TEXT        NOT NULL COMMENT '简历原文中的待修改片段',
    suggested_text TEXT        NOT NULL COMMENT 'AI 建议片段',
    user_text      TEXT        NULL COMMENT '用户自己输入的修改片段',
    start_offset   INT         NOT NULL COMMENT '原句在 text_content 中的起始下标',
    end_offset     INT         NOT NULL COMMENT '原句结束下标（不含）',
    category       VARCHAR(20) NULL,
    priority       VARCHAR(10) NULL,
    reason         VARCHAR(500) NULL,
    risk_level     VARCHAR(10) NULL,
    status         TINYINT     NOT NULL DEFAULT 0 COMMENT '0待处理 1已采纳 2已忽略',
    created_at     DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_resume_edit_status (resume_id, status),
    KEY idx_resume_edit_user (user_id),
    CONSTRAINT fk_resume_edit_resume FOREIGN KEY (resume_id) REFERENCES resumes(id) ON DELETE CASCADE,
    CONSTRAINT fk_resume_edit_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='简历句子级修改建议';

-- 种子简历的示例建议（偏移对应 resumes.id=1 的 text_content）
INSERT INTO resume_edit_suggestions
    (resume_id, user_id, original_text, suggested_text, start_offset, end_offset,
     category, priority, reason, risk_level, status)
SELECT 1, 1,
       '暑期运营实习 3 个月，独立负责公众号周更',
       '暑期运营实习 3 个月，独立负责公众号周更与内容选题',
       58, 79, '项目', '高', '补充具体工作内容，信息更完整', 'low', 0
WHERE EXISTS (SELECT 1 FROM resumes WHERE id = 1)
  AND NOT EXISTS (
      SELECT 1 FROM resume_edit_suggestions
      WHERE resume_id = 1 AND start_offset = 58 AND end_offset = 79
  );

INSERT INTO resume_edit_suggestions
    (resume_id, user_id, original_text, suggested_text, start_offset, end_offset,
     category, priority, reason, risk_level, status)
SELECT 1, 1,
       '每周复盘完读率与涨粉曲线，用数据指导选题',
       '每周复盘完读率、涨粉曲线与转化数据，用数据指导选题',
       96, 116, '技能', '中', '补充数据复盘维度', 'low', 0
WHERE EXISTS (SELECT 1 FROM resumes WHERE id = 1)
  AND NOT EXISTS (
      SELECT 1 FROM resume_edit_suggestions
      WHERE resume_id = 1 AND start_offset = 96 AND end_offset = 116
  );
