package com.yuzhijie.career.trace.module.resume.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Schema(description = "应用简历修改结果")
public class ApplyResumeEditsVO {
    private Long resumeId;
    private Integer appliedCount;
    @Schema(description = "应用修改后的文本")
    private String editedText;
}
