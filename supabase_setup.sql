-- =============================================
-- TCL Admin - Supabase DB 설정 SQL
-- Supabase > SQL Editor 에서 실행하세요
-- =============================================

-- 1. 뉴스 게시판 테이블
CREATE TABLE IF NOT EXISTS news (
  id          BIGSERIAL PRIMARY KEY,
  title       TEXT NOT NULL,
  content     TEXT,
  author      TEXT DEFAULT 'admin',
  is_notice   BOOLEAN DEFAULT FALSE,
  view_count  INTEGER DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 2. 방문자 로그 테이블
CREATE TABLE IF NOT EXISTS visit_logs (
  id          BIGSERIAL PRIMARY KEY,
  page        TEXT,
  referrer    TEXT,
  user_agent  TEXT,
  visited_at  TIMESTAMPTZ DEFAULT NOW()
);

-- =============================================
-- RLS (보안 정책) 설정
-- =============================================

-- news 테이블 RLS 활성화
ALTER TABLE news ENABLE ROW LEVEL SECURITY;

-- 기존 정책 삭제 후 재생성 (중복 오류 방지)
DROP POLICY IF EXISTS "news_public_read"  ON news;
DROP POLICY IF EXISTS "news_admin_insert" ON news;
DROP POLICY IF EXISTS "news_admin_update" ON news;
DROP POLICY IF EXISTS "news_admin_delete" ON news;

CREATE POLICY "news_public_read" ON news
  FOR SELECT USING (TRUE);

CREATE POLICY "news_admin_insert" ON news
  FOR INSERT WITH CHECK (auth.role() = 'authenticated');

CREATE POLICY "news_admin_update" ON news
  FOR UPDATE USING (auth.role() = 'authenticated');

CREATE POLICY "news_admin_delete" ON news
  FOR DELETE USING (auth.role() = 'authenticated');

-- visit_logs 테이블 RLS 활성화
ALTER TABLE visit_logs ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "visit_public_insert" ON visit_logs;
DROP POLICY IF EXISTS "visit_admin_read"    ON visit_logs;

CREATE POLICY "visit_public_insert" ON visit_logs
  FOR INSERT WITH CHECK (TRUE);

CREATE POLICY "visit_admin_read" ON visit_logs
  FOR SELECT USING (auth.role() = 'authenticated');

-- =============================================
-- 샘플 뉴스 데이터
-- =============================================
INSERT INTO news (title, content, author, is_notice)
VALUES ('Homepage Renewal Notice', '<p>TCL 홈페이지가 새롭게 오픈했습니다.</p>', 'admin', TRUE);

-- =============================================
-- 통계용 뷰 (일별/월별/연간)
-- =============================================
CREATE OR REPLACE VIEW stats_daily AS
SELECT DATE(visited_at) AS date, COUNT(*) AS count
FROM visit_logs
GROUP BY DATE(visited_at)
ORDER BY date DESC;

CREATE OR REPLACE VIEW stats_monthly AS
SELECT TO_CHAR(visited_at, 'YYYY-MM') AS month, COUNT(*) AS count
FROM visit_logs
GROUP BY TO_CHAR(visited_at, 'YYYY-MM')
ORDER BY month DESC;

CREATE OR REPLACE VIEW stats_yearly AS
SELECT TO_CHAR(visited_at, 'YYYY') AS year, COUNT(*) AS count
FROM visit_logs
GROUP BY TO_CHAR(visited_at, 'YYYY')
ORDER BY year DESC;

-- 뷰에도 RLS 읽기 권한 (로그인 사용자만)
GRANT SELECT ON stats_daily TO authenticated;
GRANT SELECT ON stats_monthly TO authenticated;
GRANT SELECT ON stats_yearly TO authenticated;
