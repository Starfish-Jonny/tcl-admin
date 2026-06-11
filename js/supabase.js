// =============================================
// Supabase 설정 파일
// 아래 두 값을 Supabase 프로젝트 설정에서 복사하세요
// Supabase > Settings > API
// =============================================
const SUPABASE_URL  = 'https://qfruitirrelrkpdnrvkg.supabase.co';       // 예: https://xxxx.supabase.co
const SUPABASE_ANON = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmcnVpdGlycmVscmtwZG5ydmtnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODExMjQ2MTksImV4cCI6MjA5NjcwMDYxOX0.7f93MXsWjhmncbpPBuVAo-GwM4hB0pAMVy75bWvv7nU';  // 예: eyJhbGc...

import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js/+esm';
export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON);
