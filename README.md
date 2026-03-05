# Stock-Screener

투자기업 중심(PostgreSQL)으로 시작하기 위한 최소 구성을 제공합니다.

## 1) PostgreSQL 실행

```bash
docker compose up -d
```

초기 실행 시 `db/init/001_create_investment_company.sql`이 자동 실행되어
`investment_company` 테이블이 생성됩니다.

## 2) 스키마 개요

핵심 객체는 `investment_company`이며,
- 행 PK: `investment_company_id` (기업 고유 ID)
- 주요 열: `investment_company_name` (투자기업명)

### DDL 요약

- `investment_company_id BIGSERIAL PRIMARY KEY`
- `investment_company_name VARCHAR(255) NOT NULL UNIQUE`
- `created_at`, `updated_at` 타임스탬프
- 업데이트 시 `updated_at` 자동 갱신 트리거

## 3) 접속 예시

```bash
docker exec -it stock-postgres psql -U stock_user -d stock_db
```

```sql
SELECT investment_company_id, investment_company_name
FROM investment_company;
```
