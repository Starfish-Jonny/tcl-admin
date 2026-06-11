/**
 * TCL 홈페이지 방문자 트래킹 스크립트 (Supabase 버전)
 *
 * 홈페이지 모든 페이지 </body> 위에 추가:
 * <script src="https://[your-vercel-domain]/js/tracker.js"></script>
 */
(function () {
  var SUPABASE_URL  = 'https://qfruitirrelrkpdnrvkg.supabase.co';
  var SUPABASE_ANON = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmcnVpdGlycmVscmtwZG5ydmtnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODExMjQ2MTksImV4cCI6MjA5NjcwMDYxOX0.7f93MXsWjhmncbpPBuVAo-GwM4hB0pAMVy75bWvv7nU';

  function sendTrack() {
    try {
      fetch(SUPABASE_URL + '/rest/v1/visit_logs', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'apikey': SUPABASE_ANON,
          'Authorization': 'Bearer ' + SUPABASE_ANON,
          'Prefer': 'return=minimal'
        },
        body: JSON.stringify({
          page: window.location.pathname + window.location.search,
          referrer: document.referrer || '',
          user_agent: navigator.userAgent
        }),
        keepalive: true
      }).catch(function(){});
    } catch(e){}
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', sendTrack);
  } else {
    sendTrack();
  }
})();
