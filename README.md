# LABS3.0 팀 도구 (labs3-tools)

플러그인 안의 스킬은 `플러그인이름:스킬이름`으로 따로 구분되어, 각자 쓰던 스킬 파일을 덮어쓰지 않습니다.

| 플러그인 | 스킬 | 호출어 | 현재 버전 |
|---|---|---|---|
| labs3-qa | qa-test-flow | `{숫자} 테스트 진행` / `테스트 게시` / `테스트 전달` / `테스트 완료` | 1.0.2 |

> **한 줄 안내:** 새 세션이면 플러그인을 쓰고, 이미 열려 있는 세션이면 깃의 md 경로를 알려 주세요.

## 설치
Claude Code에서 순서대로 입력합니다.
```
/plugin marketplace add rrrrrrr-a/labs3-qa-tools
/plugin install labs3-qa@labs3-tools
```
(zip으로 받은 경우: 압축을 푼 폴더 경로를 `/plugin marketplace add <폴더경로>`에 넣습니다.)
설치 후 Claude Code를 다시 시작하면 `labs3-qa:qa-test-flow` 스킬이 보입니다.

> 설치한 뒤에는 **새 세션부터** 스킬이 보입니다. 이미 열려 있는 세션에서는 `qa-test-flow.md`(SKILL.md) 내용을 붙여 넣거나, 파일 경로를 알려 주고 "이 규칙대로 해 줘"라고 요청하세요. (그 세션에서만 유효)

## 업데이트
새 버전 폴더로 교체한 뒤:
```
/plugin marketplace update labs3-tools
/plugin update labs3-qa@labs3-tools
```

## 삭제
```
/plugin uninstall labs3-qa@labs3-tools
```

## 변경 이력
- 1.0.2 (2026-12-21): 부_검수 댓글 표의 완료여부 칸을 이모지(☐/☑)가 아니라 체크 가능한 Jira 작업 항목으로 작성하도록 변경.
- 1.0.1 (2026-12-17): 부_검수 댓글은 인사말 없이 `[환경]`부터 작성하도록 변경.
- 1.0.0 (2026-12-17): 최초 배포. 단계별 승인, 전부 통과 시 완료 승인, 개발 티켓 상태 변경은 도구가 처리.

## 단독 md (기존 세션용)
`dist/qa-test-flow.md`를 대화에 붙여 넣거나 경로를 알려 주세요. 최신 내용은 이 저장소의 `dist/qa-test-flow.md` 입니다.
