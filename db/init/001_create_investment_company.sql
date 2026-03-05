-- 투자기업 테이블: 기업 데이터를 가장 먼저 적재하는 핵심 엔티티
CREATE TABLE IF NOT EXISTS investment_company (
    investment_company_id BIGSERIAL PRIMARY KEY,
    investment_company_name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE investment_company IS '투자 대상 기업 기본 정보';
COMMENT ON COLUMN investment_company.investment_company_id IS '투자기업 고유 ID(PK)';
COMMENT ON COLUMN investment_company.investment_company_name IS '투자기업명';

-- updated_at 자동 갱신 트리거
CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_investment_company_updated_at ON investment_company;
CREATE TRIGGER trg_investment_company_updated_at
BEFORE UPDATE ON investment_company
FOR EACH ROW
EXECUTE FUNCTION set_updated_at();
