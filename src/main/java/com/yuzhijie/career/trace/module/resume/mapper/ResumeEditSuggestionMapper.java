package com.yuzhijie.career.trace.module.resume.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.yuzhijie.career.trace.module.resume.entity.ResumeEditSuggestion;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface ResumeEditSuggestionMapper extends BaseMapper<ResumeEditSuggestion> {

    @Select("""
            SELECT * FROM resume_edit_suggestions
            WHERE resume_id = #{resumeId}
            ORDER BY start_offset, id
            """)
    List<ResumeEditSuggestion> selectByResumeId(@Param("resumeId") Long resumeId);
}
