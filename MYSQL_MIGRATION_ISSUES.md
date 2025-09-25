# MySQL 마이그레이션 사이드 이슈 검토

## 발견된 이슈 및 해결 방안

### 1. ✅ 타임존 설정
- **이슈**: PostgreSQL과 MySQL의 타임존 처리 차이
- **해결**: `serverTimezone=UTC` 파라미터 추가됨
- **현재 상태**: 해결 완료

### 2. ✅ 문자 인코딩
- **이슈**: 한글 데이터 처리 문제 가능성
- **해결**: 
  - URL에 `characterEncoding=UTF-8` 추가됨
  - 테이블 생성 시 `utf8mb4` 및 `utf8mb4_unicode_ci` 설정
- **현재 상태**: 해결 완료

### 3. ✅ SQL 예약어
- **이슈**: `name`이 MySQL 예약어는 아니지만 주의 필요
- **해결**: 백틱(`) 사용 없이도 동작하나, 필요시 추가 가능
- **현재 상태**: 문제 없음

### 4. ⚠️ MySQL 특유 이슈 (추가 수정 완료)
- **이슈**: UPDATE 문에서 자기 테이블 참조 시 오류
- **해결**: 서브쿼리를 한 번 더 감싸서 해결
  ```sql
  -- 변경 전
  WHERE id = (SELECT id FROM subway_stations WHERE ... LIMIT 1)
  -- 변경 후  
  WHERE id = (SELECT id FROM (SELECT id FROM subway_stations WHERE ... LIMIT 1) AS temp)
  ```

### 5. ✅ 인덱스 성능
- **이슈**: 거리 계산 쿼리 성능
- **해결**: 
  - 복합 인덱스 `idx_coordinates (latitude, longitude)` 생성
  - 향후 MySQL의 공간 인덱스(SPATIAL INDEX) 활용 가능
- **현재 상태**: 기본 최적화 완료

### 6. ✅ Boolean 타입
- **이슈**: PostgreSQL boolean vs MySQL TINYINT(1)
- **해결**: 
  - SQL에서 `true/false` → `1/0` 변경 완료
  - MyBatis가 자동으로 매핑 처리
- **현재 상태**: 해결 완료

### 7. ✅ 트랜잭션 격리 수준
- **이슈**: PostgreSQL은 기본적으로 READ COMMITTED, MySQL은 REPEATABLE READ
- **영향**: 단일 @Transactional 사용 확인, 문제 없음
- **현재 상태**: 추가 설정 불필요

## 추가 권장사항

### 1. 연결 파라미터 최적화
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/transportation_db?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8&allowPublicKeyRetrieval=true&useServerPrepStmts=true&cachePrepStmts=true
```

### 2. 대소문자 구분 주의
- Windows MySQL: 테이블명 대소문자 구분 안함
- Linux MySQL: 테이블명 대소문자 구분함
- 권장: 모든 환경에서 소문자 사용

### 3. SQL 모드 설정 (필요시)
```sql
SET GLOBAL sql_mode = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
```

## 결론
주요 마이그레이션 이슈들이 모두 해결되었으며, 추가적인 사이드 이슈는 발견되지 않았습니다.