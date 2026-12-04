const CACHE_NAME = 'kelvan-studio-v3';
const CORE = [
  './', './index.html',
  './fonts/NotoSerifDevanagari-Bold.ttf', './fonts/NotoSerifDevanagari-Regular.ttf',
  './fonts/NotoSansDevanagari-Bold.ttf', './fonts/NotoSansDevanagari-Regular.ttf'
];
self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE_NAME).then(c => c.addAll(CORE)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const u = e.request.url;
  if (u.startsWith('https://fonts.googleapis.com/') || u.startsWith('https://fonts.gstatic.com/') || u.startsWith(self.location.origin)) {
    e.respondWith(
      caches.match(e.request).then(hit => hit || fetch(e.request).then(resp => {
        if (resp && (resp.status === 200 || resp.type === 'opaque')) {
          const cl = resp.clone();
          caches.open(CACHE_NAME).then(c => c.put(e.request, cl));
        }
        return resp;
      }).catch(() => hit))
    );
  }
});
