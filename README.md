# Agent Marketplace Starter

Codex와 Claude Code에서 GitHub 저장소를 마켓플레이스로 등록해 플러그인을 설치할 수 있도록 만든 시작 템플릿입니다.

이 저장소는 하나의 공통 플러그인 폴더를 두고, 도구별 마켓플레이스 파일을 함께 제공합니다.

- Codex: `.agents/plugins/marketplace.json`
- Claude Code: `.claude-plugin/marketplace.json`
- Plugin root: `plugins/agent-marketplace-starter`
- Sample skill: `plugins/agent-marketplace-starter/skills/plugin-publisher/SKILL.md`

## 먼저 바꿀 값

배포 전에 아래 TODO 값을 실제 정보로 바꾸세요.

- `.codex-plugin/plugin.json`의 `author`, `homepage`, `repository`, 정책 URL
- `.claude-plugin/marketplace.json`의 `owner`
- 저장소 이름을 바꿀 경우 모든 `agent-marketplace-starter` 문자열

## 로컬 검증

PowerShell에서 실행합니다.

```powershell
.\scripts\validate-marketplace.ps1
```

## Codex에 등록

GitHub에 올린 뒤 사용자는 다음 중 하나로 등록할 수 있습니다.

```bash
codex plugin marketplace add owner/repo
codex plugin marketplace add owner/repo --ref main
```

또는 저장소를 clone한 뒤 해당 폴더를 Codex에서 열고 `/plugins`에서 `Agent Marketplace Starter` 마켓플레이스를 확인합니다.

## Claude Code에 등록

GitHub에 올린 뒤 사용자는 Claude Code에서 다음을 실행합니다.

```text
/plugin marketplace add owner/repo
/plugin install agent-marketplace-starter@agent-marketplace-starter
```

로컬 개발 중에는 다음처럼 플러그인 폴더를 직접 로드할 수 있습니다.

```bash
claude --plugin-dir ./plugins/agent-marketplace-starter
```

## Harness 관련 메모

Harness IDP 플러그인은 Backstage 기반 프론트엔드/백엔드 플러그인 체계라서 Codex/Claude Code 플러그인과 같은 패키지 규격이 아닙니다. 이 저장소는 에이전트 스킬/마켓플레이스 배포용 시작점으로 쓰고, Harness IDP용 배포가 필요하면 별도 Backstage plugin 패키지를 추가하는 편이 안전합니다.

## 다음 작업

1. `plugins/agent-marketplace-starter` 폴더명을 실제 플러그인 이름으로 바꿉니다.
2. `skills/plugin-publisher/SKILL.md`를 실제 기능 스킬로 교체하거나 새 스킬을 추가합니다.
3. README의 `owner/repo`를 실제 GitHub 경로로 바꿉니다.
4. 태그 기반 릴리스를 쓸 경우 manifest version을 함께 올립니다.
