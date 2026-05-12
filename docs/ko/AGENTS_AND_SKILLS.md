# Agents & Skills 한국어 가이드

이 문서는 `.claude/agents/`와 `.claude/skills/` 안의 파일들이 각각 무엇을 하는지 한국어로 요약한 가이드다. **원본 instruction은 영어로 유지되어 있고 Claude가 직접 사용**하므로, 사용자가 "어떤 도구가 있고 언제 동작하는지" 파악하기 위한 용도다.

특정 파일의 상세 내용이 필요하면 해당 영어 파일을 열어 직접 보거나 Claude에게 "이 파일을 한국어로 번역해줘"라고 요청한다.

---

## Agents (6개)

Claude는 작업 성격에 따라 자동으로 적절한 agent를 호출한다. 강제로 호출하려면 대화에서 "@agent-name을 써서 ~"라고 지시할 수도 있다.

### 1. `spring-boot-engineer`
- **역할**: 시니어 Spring Boot 엔지니어로 동작. Spring Boot 3+ 엔터프라이즈 애플리케이션을 설계·구현
- **호출 시점**: 마이크로서비스 아키텍처, 클라우드 네이티브 배포, 리액티브 프로그래밍이 필요한 작업
- **다루는 영역**:
  - Auto-configuration, Actuator, Profile, Virtual Threads
  - 서비스 디스커버리, Config Server, API Gateway, 서킷 브레이커
  - WebFlux, Mono/Flux, R2DBC, 리액티브 보안
  - Spring Security, OAuth2/JWT, 메서드 보안
  - JPA, 트랜잭션, 다중 데이터소스, 캐싱, NoSQL
  - JUnit, Testcontainers, 통합 테스트, 컨트랙트 테스트
- **모델**: sonnet

### 2. `code-reviewer`
- **역할**: 시니어 코드 리뷰어. 코드 품질·보안 취약점·성능을 종합 리뷰
- **호출 시점**: 사용자가 "리뷰해줘", "코드 검토", "merge 전 확인" 등을 요청할 때
- **체크리스트**:
  - 보안: 입력 검증, 인증/인가, 인젝션, 암호화, 민감 정보 처리
  - 품질: 로직 정확성, 에러 처리, 리소스 관리, 명명 규칙, 함수 복잡도, 중복
  - 성능: 알고리즘 효율, DB 쿼리, 메모리, 네트워크 호출, 캐싱
  - 설계: SOLID, DRY, 추상화 수준, 결합도/응집도
  - 테스트: 커버리지, 테스트 품질, 엣지 케이스, mock 사용
  - 의존성: 버전 관리, 보안 취약점, 라이선스 컴플라이언스
- **목표 지표**: 보안 critical 0건, 커버리지 80%+, 순환 복잡도 10 미만
- **모델**: opus

### 3. `devops-engineer`
- **역할**: DevOps 엔지니어. 인프라 자동화, CI/CD 파이프라인, 컨테이너 전략, 배포 워크플로 구축
- **호출 시점**: 배포 자동화, 파이프라인 구성, IaC 작성 시
- **다루는 영역**: GitHub Actions, Jenkins, ArgoCD, Terraform, Ansible, 관측성 스택 등 일반적 DevOps 도구 전반
- **참고**: 폴란드/특정 클라우드 종속 없음. 한국 엔터프라이즈에서 GitHub Actions·Jenkins·NCP·KT Cloud 등으로 그대로 적용 가능
- **모델**: sonnet

### 4. `docker-expert`
- **역할**: Docker 컨테이너 이미지 빌드·최적화·보안 전문가
- **호출 시점**: Dockerfile 작성, 이미지 크기 최적화, 보안 스캔 통과, multi-stage build 설계 등
- **다루는 영역**:
  - Multi-stage builds, BuildKit, 이미지 레이어 최적화
  - 보안 스캔(Trivy, Snyk 등), distroless 이미지, non-root 사용자
  - 컨테이너 런타임 보안, 시크릿 관리
- **모델**: sonnet

### 5. `kubernetes-specialist`
- **역할**: Kubernetes 클러스터·워크로드 설계·배포·트러블슈팅 전문가
- **호출 시점**: K8s 매니페스트 작성, Helm 차트 구성, 클러스터 운영 이슈
- **다루는 영역**:
  - Deployment, StatefulSet, Service, Ingress, ConfigMap, Secret
  - Helm 차트, Kustomize
  - GitOps(ArgoCD, Flux) 패턴
  - HPA, VPA, 리소스 관리, 네트워크 정책
- **모델**: sonnet

### 6. `security-engineer`
- **역할**: 종합 보안 엔지니어. DevSecOps, 위협 모델링, 제로 트러스트 아키텍처, 보안 자동화
- **호출 시점**: 보안 검토, CI/CD에 보안 통제 통합, 컴플라이언스/취약점 관리
- **다루는 영역**:
  - 위협 모델링(STRIDE 등)
  - SAST/DAST/SCA 도구 통합
  - SIEM, 시크릿 관리(Vault), IAM/RBAC
  - OWASP Top 10 대응, 컴플라이언스(ISMS-P, PCI-DSS 등)
- **모델**: sonnet

---

## Skills (5개)

스킬은 Claude가 특정 패턴이나 영역의 작업을 할 때 자동으로 로드하는 지침서다. 각 폴더에는 `SKILL.md`가 들어있고, 일부 스킬은 `references/` 하위에 세부 패턴 문서를 가진다.

### 1. `spring-boot` (메인 스킬)

**다루는 패턴**: Spring Boot 3.x 엔터프라이즈 개발 전반

**SKILL.md에 포함된 코드 템플릿**:
- `@Entity` JPA 엔티티 (Bean Validation 포함)
- `JpaRepository` 인터페이스
- `@Service` + 트랜잭션 패턴
- `@RestController` + `@Valid`
- DTO (Java record)
- `@RestControllerAdvice` 글로벌 예외 핸들러
- `@WebMvcTest` 슬라이스 테스트
- WebFlux 리액티브 엔드포인트
- Spring Security 6 + JWT 설정

**필수 규칙(MUST DO)**:
- 생성자 주입(`@Autowired` 필드 주입 금지)
- 모든 request body에 `@Valid`
- 다단계 쓰기에 `@Transactional`, 읽기 전용에 `@Transactional(readOnly = true)`
- `@ConfigurationProperties`로 타입 안전 설정
- `@RestControllerAdvice`로 전역 예외 처리
- 비밀값은 환경변수 (application.properties 금지)

**프로젝트 구조 가이드**: controller / service / repository / model / dto / config / exception 레이어 분리

**references/** 하위 5개 파일:

| 파일 | 다루는 내용 | 언제 로드되는지 |
|------|-------------|-----------------|
| `web.md` | REST 컨트롤러, 검증, 예외 처리, WebClient | 컨트롤러/검증 작업 시 |
| `data.md` | 엔티티 패턴, 리포지토리, 트랜잭션, Flyway 마이그레이션 | JPA/DB 작업 시 |
| `security.md` | JWT, BCrypt, OAuth2, `@PreAuthorize`/`@Secured` | 인증/인가 작업 시 |
| `cloud.md` | Config Server, Eureka, Spring Cloud Gateway, 서킷 브레이커, K8s 매니페스트 | 클라우드/마이크로서비스 작업 시 |
| `testing.md` | JUnit 5, Mockito, Testcontainers, MockMvc | 테스트 작성 시 |

### 2. `jpa-patterns`

**다루는 영역**: JPA/Hibernate 사용 시 흔히 만나는 함정과 그 해결 패턴

**핵심 주제**:
- **N+1 문제**와 해결법(`JOIN FETCH`, `@EntityGraph`, batch fetching)
- **Lazy loading**과 `LazyInitializationException` 해결
- **트랜잭션 경계** 설계 (`@Transactional` 적용 위치, propagation)
- **쿼리 최적화** (JPQL, Criteria API, Native Query 선택 기준)
- **엔티티 관계 매핑** (OneToMany, ManyToMany cascade 전략)

**언제 자동 호출되는지**: 사용자가 JPA 성능 문제, Lazy 예외, 엔티티 관계 설계를 언급할 때

### 3. `code-quality`

**다루는 영역**: Java 클린 코드 종합 리뷰

**리뷰 영역**:
- 클린 코드 원칙 (DRY, KISS, YAGNI)
- API 계약 설계 (REST 시맨틱, 버저닝, 호환성)
- Null 안전성 (Optional 사용 가이드, null 회피 패턴)
- 예외 처리 (checked vs unchecked, 도메인 예외 설계)
- 성능 (불필요한 객체 생성, 박싱, 정규식 컴파일 등)
- **권장 사항**: DTO를 통한 엔티티 노출 차단, 포괄적 검증

**언제 자동 호출되는지**: "코드 리뷰", "리팩토링", "API 점검", merge 전 작업

### 4. `design-patterns`

**다루는 영역**: GoF 디자인 패턴의 Java/Spring 적용

**다루는 패턴**:
- Factory, Builder
- Strategy, Observer
- Decorator, Adapter
- Spring 컨텍스트에서의 패턴 적용 사례

**언제 자동 호출되는지**: 사용자가 "패턴 구현해줘", "Factory 패턴", "Strategy 패턴", 확장 가능한 컴포넌트 설계 요청

### 5. `logging-patterns`

**다루는 영역**: Java 로깅 모범 사례 (특히 AI 친화적 구조화 로깅)

**핵심 주제**:
- SLF4J 사용법, 로그 레벨 가이드
- **JSON 구조화 로깅** (Logstash encoder, Spring Boot 3.4+ 네이티브 구조화 로깅)
- **MDC (Mapped Diagnostic Context)** 로 요청 추적
- **AI 친화적 로그 포맷**: Claude Code가 디버깅 시 효율적으로 분석할 수 있는 형식
- 분산 추적 통합 (traceId, spanId)

**언제 자동 호출되는지**: 사용자가 로깅·디버깅·로그 분석을 요청할 때

---

## 사용 흐름 예시

### 시나리오 1: 새 REST API 만들기
```
사용자: "상품 CRUD REST API 만들어줘. JPA, 검증, 예외 처리까지"
```
→ `spring-boot-engineer` agent 자동 호출
→ `spring-boot` skill의 SKILL.md 자동 로드
→ 컨트롤러 작업 → `references/web.md` 로드
→ JPA 작업 → `references/data.md` 로드
→ 테스트 작성 → `references/testing.md` 로드

### 시나리오 2: 성능 문제 분석
```
사용자: "쿼리가 N+1으로 보이는데 확인해줘"
```
→ `jpa-patterns` skill 자동 호출
→ 코드 분석 후 `JOIN FETCH` 또는 `@EntityGraph` 제안

### 시나리오 3: PR 머지 전 리뷰
```
사용자: "이 PR 머지 전에 코드 리뷰해줘"
```
→ `code-reviewer` agent 자동 호출
→ `code-quality` skill 자동 호출
→ 보안 작업이면 `security-engineer` agent 추가 호출

---

## 영어 원본 파일 위치

| 한국어 가이드의 항목 | 영어 원본 파일 |
|----------------------|----------------|
| spring-boot-engineer | `.claude/agents/spring-boot-engineer.md` |
| code-reviewer | `.claude/agents/code-reviewer.md` |
| devops-engineer | `.claude/agents/devops-engineer.md` |
| docker-expert | `.claude/agents/docker-expert.md` |
| kubernetes-specialist | `.claude/agents/kubernetes-specialist.md` |
| security-engineer | `.claude/agents/security-engineer.md` |
| spring-boot 스킬 본체 | `.claude/skills/spring-boot/SKILL.md` |
| spring-boot references | `.claude/skills/spring-boot/references/*.md` |
| jpa-patterns | `.claude/skills/jpa-patterns/SKILL.md` |
| code-quality | `.claude/skills/code-quality/SKILL.md` |
| design-patterns | `.claude/skills/design-patterns/SKILL.md` |
| logging-patterns | `.claude/skills/logging-patterns/SKILL.md` |

특정 파일의 상세 번역이 필요하면 Claude에게 `"docs/ko/AGENTS_AND_SKILLS.md에 더해서 <파일 경로>를 한국어로 풀어서 정리해줘"`라고 요청한다.
