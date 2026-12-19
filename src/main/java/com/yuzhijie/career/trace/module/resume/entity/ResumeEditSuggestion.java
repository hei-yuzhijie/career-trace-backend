package com.yuzhijie.career.trace.module.resume.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("resume_edit_suggestions")
public class ResumeEditSuggestion {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long resumeId;
    private Long userId;
    private String originalText;
    private String suggestedText;
    private String userText;
    private Integer startOffset;
    private Integer endOffset;
    private String category;
    private String priority;
    private String reason;
    private String riskLevel;
    /** 0 待处理 / 1 已采纳 / 2 已忽略 */
    private Integer status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
