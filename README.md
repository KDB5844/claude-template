# Spring Boot용 Claude Code 템플릿 (한국 환경판)

Claude Code로 Spring Boot 애플리케이션을 빠르게 시작하기 위한 템플릿이다. 이 리포지토리를 clone한 뒤 Claude Code 세션을 열고 만들고 싶은 애플리케이션을 한국어로 요청하면, 정의된 에이전트와 스킬이 자동으로 동작해 Spring Boot 프로젝트를 생성한다.

## 빠른 시작

### 방식 A — start.spring.io 결과에 Claude 설정만 추가 (권장)

실제 의존성·빌드 설정은 [start.spring.io](https://start.spring.io)가 가장 잘 만들어주므로, 거기서 생성한 프로젝트에 이 템플릿의 Claude 설정만 덧붙이는 방식이다.

```bash
# 1) start.spring.io에서 ZIP 받아서 풀기 (또는 spring CLI 사용)
cd ~/projects
unzip ~/Downloads/my-app.zip

# 2) 이 템플릿을 한 번만 clone 해두기
git clone https://github.com/KDB5844/claude-template.git ~/tools/claude-spring-template

# 3) 자동화 스크립트 실행
~/tools/claude-spring-template/scripts/apply-claude-template.sh ~/projects/my-app

# 4) Claude Code 시작
cd ~/projects/my-app && claude
```

스크립트가 `.claude/`, `.claude-plugin/`, `CLAUDE.md`, `LICENSE`, `docs/`를 복사하고 `README.md` 끝에 attribution을 추가한다. 기존 `build.gradle`/`settings.gradle`/`.gitignore`/`src/`는 그대로 유지한다.

### 방식 B — 이 템플릿만으로 시작 (빠른 프로토타입)

```bash
git clone https://github.com/KDB5844/claude-template.git my-spring-app
cd my-spring-app
rm -rf .git              # 본인 git 히스토리로 새로 시작
git init
claude                   # Claude Code 시작
```

이 경우 `build.gradle`/`settings.gradle`이 placeholder 상태이므로, 첫 작업을 요청하면 Claude가 **`group`, `rootProject.name`, Java/Spring Boot 버전, dependencies**를 묻고 채운다. 빠르게 시작할 수 있지만 dependencies 선택의 편의성은 start.spring.io보다 낮다.

## 디렉토리 구조

```
.
├── .claude
│   ├── agents
│   │   ├── code-reviewer.md
│   │   ├── devops-engineer.md
│   │   ├── docker-expert.md
│   │   ├── kubernetes-specialist.md
│   │   ├── security-engineer.md
│   │   └── spring-boot-engineer.md
│   ├── settings.local.json
│   └── skills
│       ├── code-quality/
│       ├── design-patterns/
│       ├── jpa-patterns/
│       ├── logging-patterns/
│       └── spring-boot/
│           ├── SKILL.md
│           └── references/        # 영역별 상세 패턴
│               ├── cloud.md
│               ├── data.md
│               ├── security.md
│               ├── testing.md
│               └── web.md
├── .claude-plugin
│   └── plugin.json
├── docs
│   └── ko
│       └── AGENTS_AND_SKILLS.md    # agent/skill 한국어 가이드
├── scripts
│   └── apply-claude-template.sh    # start.spring.io 결과에 Claude 설정 자동 추가
├── CLAUDE.md                       # Claude 작업 지침 (한국어)
├── LICENSE                         # Apache 2.0
├── README.md
├── build.gradle                    # group/version/Java toolchain placeholder
└── settings.gradle                 # rootProject.name placeholder
```

## 한국 환경에 맞춰 조정된 규칙

원본 템플릿 대비 다음이 변경되었다:

| 항목 | 원본 | 이 템플릿 |
|------|------|-----------|
| 빌드 도구 | Maven (`pom.xml`) | **Gradle Groovy DSL** (`build.gradle`) |
| `group` ID | `pl.piomin.services` 강제 | `{{GROUP}}` placeholder — 첫 작업 시 사용자에게 물음 |
| Lombok | 사용 금지 | **사용 가능** (한국 Spring 표준) |
| CI 파이프라인 | CircleCI 강제 생성 | 사용자가 CI 도구를 지정할 때만 생성 |
| Docker Compose | 항상 생성 | 외부 컴포넌트 필요 시에만 생성 |
| 응답 언어 | 영어 | 한국어 (코드/식별자는 영어) |
| 의존성 버전 | 항상 최신 | 최신 안정 LTS 우선 |

세부 지침은 [CLAUDE.md](CLAUDE.md) 참고.

> **각 agent와 skill이 무엇을 하는지 한국어로 알고 싶다면** → [docs/ko/AGENTS_AND_SKILLS.md](docs/ko/AGENTS_AND_SKILLS.md)
> (영어 원본 instruction은 Claude 작동을 위해 그대로 유지되어 있고, 이 가이드는 사용자가 전체 그림을 파악하기 위한 한국어 요약본임)

## 포함된 에이전트 (6)

| 에이전트 | 용도 |
|----------|------|
| `spring-boot-engineer` | Spring Boot 3+ 엔터프라이즈 애플리케이션 개발 |
| `code-reviewer` | 코드 품질·보안·성능 종합 리뷰 |
| `devops-engineer` | CI/CD 파이프라인, 인프라 자동화 |
| `docker-expert` | 컨테이너 이미지 최적화·보안 |
| `kubernetes-specialist` | K8s 클러스터 설계·배포 |
| `security-engineer` | DevSecOps, 위협 모델링, 보안 자동화 |

## 포함된 스킬 (5)

| 스킬 | 용도 |
|------|------|
| `spring-boot` | REST API, JPA, Security, 테스트, Cloud-native 패턴 |
| `jpa-patterns` | N+1, lazy loading, 트랜잭션, 엔티티 관계 |
| `code-quality` | Java 클린 코드, API 계약, 예외 처리, null 안전성 |
| `design-patterns` | Factory, Builder, Strategy, Observer 등 |
| `logging-patterns` | SLF4J, 구조화 로깅(JSON), MDC, 추적 |

## 라이선스 및 출처

이 프로젝트는 [piomin/claude-ai-spring-boot](https://github.com/piomin/claude-ai-spring-boot) (저작권자: Piotr Mińkowski, Apache License 2.0)를 기반으로 한국 개발 환경에 맞춰 fork·수정한 것이다.

주요 변경 사항:
- 폴란드 도메인 기반 group ID 하드코딩 제거 (placeholder화)
- Lombok 사용 금지 규칙 제거
- CircleCI 강제 생성 규칙 제거
- Claude 응답 언어를 한국어로 변경
- README 및 skills 목록을 실제 디렉토리 구조와 일치하도록 정리

이 fork도 [Apache License 2.0](LICENSE)을 따른다.
