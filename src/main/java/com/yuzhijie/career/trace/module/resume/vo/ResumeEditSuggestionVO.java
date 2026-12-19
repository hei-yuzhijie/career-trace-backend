package com.yuzhijie.career.trace.module.resume.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "简历句子级修改建议")
public class ResumeEditSuggestionVO {
    private Long suggestionId;
    @Schema(description = "待修改原文片段")
    private String originalText;
    @Schema(description = "AI 建议片段")
    private String suggestedText;
    @Schema(description = "用户自己输入的片段")
    private String userText;
    private Integer startOffset;
    private Integer endOffset;
    private String category;
    private String priority;
    private String reason;
    private String riskLevel;
    @Schema(description = "0待处理 1已采纳 2已忽略")
    private Integer status;
}
