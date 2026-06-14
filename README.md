# AI Trend Report Plugin

최신 일주일 AI 기사와 발표를 웹검색으로 조사해, 출처가 붙은 한국어 PDF 보고서를 만들도록 도와주는 Codex/Claude Code용 플러그인입니다.

이 저장소는 하나의 공통 플러그인 폴더를 두고, 도구별 마켓플레이스 파일을 함께 제공합니다.

- Codex: `.agents/plugins/marketplace.json`
- Claude Code: `.claude-plugin/marketplace.json`
- Plugin root: `plugins/ai-trend-report`
- Main skill: `plugins/ai-trend-report/skills/weekly-ai-trend-report/SKILL.md`
- PDF helper: `plugins/ai-trend-report/scripts/render-report.ps1`

## 기능

- 최신 7일 기사 기준 조사
- 영어/한국어 다중 검색어 사용
- AI 제품, 기업, 투자, 규제, 저작권, 안전, 반도체, 데이터센터 동향 정리
- 최소 12개 후보 기사 수집, 8개 이상 최종 출처 인용
- HTML, PDF, `sources.json`, `search-log.md` 산출

## 배포 전에 바꿀 값

- `plugins/ai-trend-report/.codex-plugin/plugin.json`의 `author`, `homepage`, `repository`, 정책 URL
- `.claude-plugin/marketplace.json`의 `owner`
- `README.md`의 `owner/repo`
- `LICENSE`의 저작권자

## 로컬 검증

PowerShell에서 실행합니다.

```powershell
.\scripts\validate-marketplace.ps1
```

## Codex에 등록

GitHub에 올린 뒤 사용자는 다음 중 하나로 등록할 수 있습니다.

```bash
codex plugin marketplace add owner/repo --ref main
```

그 다음 Codex의 `/plugins`에서 `AI Trend Report Plugins` 마켓플레이스를 열고 `AI Trend Report`를 설치합니다.

## Claude Code에 등록

GitHub에 올린 뒤 사용자는 Claude Code에서 다음을 실행합니다.

```text
/plugin marketplace add owner/repo
/plugin install ai-trend-report@ai-trend-report-marketplace
```

로컬 개발 중에는 다음처럼 플러그인 폴더를 직접 로드할 수 있습니다.

```bash
claude --plugin-dir ./plugins/ai-trend-report
```

## 사용 예시

```text
최신 일주일 기사를 바탕으로 AI 트렌드 PDF 보고서를 만들어줘.
```

출력 기본 폴더:

```text
ai-trend-report-YYYY-MM-DD/
```

## PDF 렌더링

플러그인은 보고서 HTML을 만든 뒤 포함된 스크립트로 PDF를 생성하도록 안내합니다.

```powershell
powershell -ExecutionPolicy Bypass -File .\plugins\ai-trend-report\scripts\render-report.ps1 -HtmlPath .\ai-trend-report-YYYY-MM-DD\ai-trend-report.html -PdfPath .\ai-trend-report-YYYY-MM-DD\ai-trend-report.pdf
```

Chrome 또는 Edge가 필요합니다.

## Harness 관련 메모

Harness IDP 플러그인은 Backstage 기반 프론트엔드/백엔드 플러그인 체계라서 Codex/Claude Code 플러그인과 같은 패키지 규격이 아닙니다. 이 저장소는 에이전트 스킬/마켓플레이스 배포용으로 쓰고, Harness IDP용 배포가 필요하면 별도 Backstage plugin 패키지를 추가하는 편이 안전합니다.
