# Skills

스킬은 Claude에게 Java/Spring 개발의 특정 패턴을 가르치는 재사용 가능한 프롬프트 모음이다.

## 구조 규칙

각 스킬 폴더는 다음을 포함한다:

| 파일 | 용도 | 대상 |
|------|------|------|
| `SKILL.md` | Claude에게 줄 지침 | AI |
| `references/*.md` | 영역별 상세 패턴 (스킬에 따라 선택) | AI (필요 시 로드) |

## 사용 가능한 스킬

| 스킬 | 설명 |
|------|------|
| [spring-boot](spring-boot/) | Spring Boot 3.x 개발 — REST API, JPA, Security, 테스트, Cloud-native 패턴 |
| [jpa-patterns](jpa-patterns/) | JPA/Hibernate 패턴 — N+1, lazy loading, 트랜잭션, 쿼리 |
| [code-quality](code-quality/) | Java 클린 코드 — API 계약, null 안전성, 예외 처리, 성능 |
| [design-patterns](design-patterns/) | 일반적 디자인 패턴의 Java 예제 (Factory, Builder, Strategy, Observer 등) |
| [logging-patterns](logging-patterns/) | SLF4J 기반 구조화 로깅(JSON), MDC, AI 친화적 로그 포맷 |

## 사용 방법

스킬은 Claude Code가 컨텍스트에 따라 자동 로드한다. 직접 호출도 가능:

```bash
# 자동 — Claude가 상황에 맞춰 스킬을 사용
> "엔티티에 N+1 문제가 있는지 확인해줘"        # jpa-patterns 로드
> "이 컨트롤러 코드 리뷰해줘"                    # code-quality 로드

# 수동 — 슬래시 명령으로 직접 호출
> /spring-boot
> /code-quality
```

## 새 스킬 추가

1. `.claude/skills/<skill-name>/` 폴더 생성
2. `SKILL.md`를 작성 (Claude에게 줄 지침, 프론트매터 포함)
3. 이 README 표 갱신
4. 루트 `README.md`의 스킬 목록 갱신

## 참고 자료

- [Claude Code Skills 공식 문서](https://code.claude.com/docs/en/skills)
