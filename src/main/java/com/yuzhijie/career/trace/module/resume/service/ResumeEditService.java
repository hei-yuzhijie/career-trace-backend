package com.yuzhijie.career.trace.module.resume.service;

import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.yuzhijie.career.trace.common.exception.BizException;
import com.yuzhijie.career.trace.common.exception.ErrorCodes;
import com.yuzhijie.career.trace.module.resume.entity.Resume;
import com.yuzhijie.career.trace.module.resume.entity.ResumeEditSuggestion;
import com.yuzhijie.career.trace.module.resume.mapper.ResumeEditSuggestionMapper;
import com.yuzhijie.career.trace.module.resume.mapper.ResumeMapper;
import com.yuzhijie.career.trace.module.resume.vo.ApplyResumeEditsVO;
import com.yuzhijie.career.trace.module.resume.vo.ResumeEditSuggestionVO;
import com.yuzhijie.career.trace.module.resume.vo.ResumeEditorVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/**
 * 简历句子级修改：原句定位、用户采纳/忽略、生成最终文本。
 */
@Service
@RequiredArgsConstructor
public class ResumeEditService {

    private static final int MAX_USER_TEXT_LENGTH = 3000;

    private final ResumeMapper resumeMapper;
    private final ResumeEditSuggestionMapper suggestionMapper;

    public ResumeEditorVO editor(Long userId, Long resumeId) {
        Resume resume = requireDone(userId, resumeId);
        List<ResumeEditSuggestionVO> suggestions = suggestionMapper.selectByResumeId(resumeId)
                .stream().map(this::toVO).toList();
        return new ResumeEditorVO(resumeId, resume.getTextContent(), resume.getEditedText(), suggestions);
    }

    @Transactional
    public ResumeEditSuggestionVO update(Long userId, Long resumeId, Long suggestionId,
                                         Integer status, String userText) {
        Resume resume = requireDone(userId, resumeId);
        if (status == null || status < 0 || status > 2) {
            throw BizException.badRequest("status 只能是 0、1、2");
        }
        ResumeEditSuggestion suggestion = suggestionMapper.selectById(suggestionId);
        if (suggestion == null || !resumeId.equals(suggestion.getResumeId())
                || !userId.equals(suggestion.getUserId())) {
            throw BizException.notFound(ErrorCodes.RESUME_EDIT_NOT_FOUND, "修改建议不存在");
        }
        String custom = userText == null ? null : userText.trim();
        if (custom != null && custom.length() > MAX_USER_TEXT_LENGTH) {
            throw BizException.badRequest(ErrorCodes.RESUME_EDIT_INVALID, "修改内容过长");
        }
        suggestion.setStatus(status);
        if (status == 1 && custom != null && !custom.isEmpty()) {
            suggestion.setUserText(custom);
        } else if (status == 2 || status == 0 || custom == null || custom.isEmpty()) {
            suggestion.setUserText(null);
        }
        suggestion.setUpdatedAt(LocalDateTime.now());
        // 必须用显式 set 才能把 user_text 清空，updateById 会忽略 null 字段
        suggestionMapper.update(null, Wrappers.<ResumeEditSuggestion>lambdaUpdate()
                .eq(ResumeEditSuggestion::getId, suggestionId)
                .set(ResumeEditSuggestion::getStatus, suggestion.getStatus())
                .set(ResumeEditSuggestion::getUserText, suggestion.getUserText())
                .set(ResumeEditSuggestion::getUpdatedAt, suggestion.getUpdatedAt()));
        // 建议状态变化后，旧的最终稿需要用户重新“应用修改”才能反映最新选择
        resumeMapper.update(null, Wrappers.<Resume>lambdaUpdate()
                .eq(Resume::getId, resumeId)
                .set(Resume::getEditedText, null)
                .set(Resume::getUpdatedAt, LocalDateTime.now()));
        return toVO(suggestion);
    }

    @Transactional
    public ApplyResumeEditsVO apply(Long userId, Long resumeId) {
        Resume resume = requireDone(userId, resumeId);
        String original = resume.getTextContent() == null ? "" : resume.getTextContent();
        List<ResumeEditSuggestion> accepted = new ArrayList<>(suggestionMapper.selectByResumeId(resumeId)
                .stream()
                .filter(item -> Integer.valueOf(1).equals(item.getStatus()))
                .toList());
        accepted.sort(Comparator.comparingInt(ResumeEditSuggestion::getStartOffset));

        int previousEnd = -1;
        for (ResumeEditSuggestion item : accepted) {
            if (item.getStartOffset() == null || item.getEndOffset() == null
                    || item.getStartOffset() < 0 || item.getEndOffset() > original.length()
                    || item.getStartOffset() >= item.getEndOffset()) {
                throw BizException.badRequest(ErrorCodes.RESUME_EDIT_INVALID, "修改建议位置非法");
            }
            if (item.getStartOffset() < previousEnd) {
                throw BizException.badRequest(ErrorCodes.RESUME_EDIT_OVERLAP, "修改建议存在重叠");
            }
            previousEnd = item.getEndOffset();
        }

        StringBuilder result = new StringBuilder(original);
        // 从后往前替换，前面的偏移不受影响
        for (int i = accepted.size() - 1; i >= 0; i--) {
            ResumeEditSuggestion item = accepted.get(i);
            String replacement = item.getUserText() != null && !item.getUserText().isBlank()
                    ? item.getUserText() : item.getSuggestedText();
            if (replacement == null) {
                replacement = "";
            }
            result.replace(item.getStartOffset(), item.getEndOffset(), replacement);
        }
        String edited = result.toString();
        resumeMapper.update(null, Wrappers.<Resume>lambdaUpdate()
                .eq(Resume::getId, resumeId)
                .set(Resume::getEditedText, edited)
                .set(Resume::getUpdatedAt, LocalDateTime.now()));
        return new ApplyResumeEditsVO(resumeId, accepted.size(), edited);
    }

    @Transactional
    public void reset(Long userId, Long resumeId) {
        requireDone(userId, resumeId);
        List<ResumeEditSuggestion> suggestions = suggestionMapper.selectByResumeId(resumeId);
        for (ResumeEditSuggestion item : suggestions) {
            suggestionMapper.update(null, Wrappers.<ResumeEditSuggestion>lambdaUpdate()
                    .eq(ResumeEditSuggestion::getId, item.getId())
                    .set(ResumeEditSuggestion::getStatus, 0)
                    .set(ResumeEditSuggestion::getUserText, null)
                    .set(ResumeEditSuggestion::getUpdatedAt, LocalDateTime.now()));
        }
        resumeMapper.update(null, Wrappers.<Resume>lambdaUpdate()
                .eq(Resume::getId, resumeId)
                .set(Resume::getEditedText, null)
                .set(Resume::getUpdatedAt, LocalDateTime.now()));
    }

    private Resume requireDone(Long userId, Long resumeId) {
        Resume resume = resumeMapper.selectById(resumeId);
        if (resume == null || !userId.equals(resume.getUserId())) {
            throw BizException.notFound(ErrorCodes.RESUME_NOT_FOUND, "简历不存在或已删除");
        }
        if (resume.getStatus() == null || resume.getStatus() != 2) {
            throw BizException.conflict(ErrorCodes.RESUME_IMPORT_NOT_READY, "请等待诊断完成后再编辑");
        }
        return resume;
    }

    private ResumeEditSuggestionVO toVO(ResumeEditSuggestion item) {
        return new ResumeEditSuggestionVO(item.getId(), item.getOriginalText(), item.getSuggestedText(),
                item.getUserText(), item.getStartOffset(), item.getEndOffset(), item.getCategory(),
                item.getPriority(), item.getReason(), item.getRiskLevel(), item.getStatus());
    }
}
