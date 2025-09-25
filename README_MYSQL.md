# MySQL 8.0 Migration Guide

## 변경 완료 사항

### 1. 의존성 변경
- `build.gradle`: PostgreSQL 드라이버를 MySQL 드라이버로 변경
  ```gradle
  implementation 'com.mysql:mysql-connector-j:8.0.33'
  ```

### 2. 데이터베이스 설정
- `application.properties`: MySQL 연결 정보로 업데이트
  ```properties
  spring.datasource.url=jdbc:mysql://localhost:3306/transportation_db?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8
  spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
  spring.datasource.username=root
  spring.datasource.password=${MYSQL_PASSWORD:password}
  ```

### 3. SQL 문법 수정
- `SubwayStationMapper.java`: boolean 값 처리
  - `true/false` → `1/0`으로 변경

### 4. MySQL 스키마
- `mysql_schema.sql` 파일 생성됨
- UTF-8 문자셋 설정
- 인덱스 최적화

## 설치 및 실행

### 1. MySQL 8.0 설치 및 데이터베이스 생성
```bash
mysql -u root -p < mysql_schema.sql
```

### 2. 환경 변수 설정 (선택사항)
```bash
export MYSQL_PASSWORD=your_password
```

### 3. 애플리케이션 실행
```bash
./gradlew bootRun
```

## 주의사항
- MySQL은 대소문자 구분이 OS에 따라 다름 (Windows: 대소문자 구분 안함, Linux: 구분함)
- `CURRENT_TIMESTAMP`는 MySQL에서도 지원되므로 변경하지 않음
- boolean 타입은 MySQL에서 TINYINT(1)로 매핑됨