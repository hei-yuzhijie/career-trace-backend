package com.yuzhijie.career.trace.module.resume.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "简历编辑页数据")
public class ResumeEditorVO {
    private Long resumeId;
    @Schema(description = "简历原文，保持不变")
    private String originalText;
    @Schema(description = "用户应用修改后的文本")
    private String editedText;
    private List<ResumeEditSuggestionVO> suggestions;
}
