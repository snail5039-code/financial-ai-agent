-- 판 종목을 7일 안에 다시 사지 않는 폰 규칙의 막힌 이유 'rebuy'를 허용한다 (2026-12-15, 사용자 결정).
ALTER TABLE proposals DROP CONSTRAINT proposals_blocked_reason_check;
ALTER TABLE proposals ADD CONSTRAINT proposals_blocked_reason_check CHECK (blocked_reason IN ('bear', 'early', 'exposure', 'small', 'rebuy'));
