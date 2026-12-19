package com.yuzhijie.career.trace.module.resume.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@Schema(description = "更新简历修改建议")
public class UpdateResumeEditRequest {
    @Schema(description = "0待处理 1已采纳 2已忽略", example = "1")
    private Integer status;
    @Schema(description = "用户自己输入的修改片段；仅 status=1 时有效", example = "独立负责公众号周更与选题")
    private String userText;
}
