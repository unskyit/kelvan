const CACHE_NAME = 'kelvan-studio-v2';
const CORE_ASSETS = [
  './',
  './index.html',
  './fonts/NotoSerifDevanagari-Bold.ttf',
  './fonts/NotoSerifDevanagari-Regular.ttf',
  './fonts/NotoSansDevanagari-Bold.ttf',
  './fonts/NotoSansDevanagari-Regular.ttf'
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(CORE_ASSETS)).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    ).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (event) => {
  const url = event.request.url;
  // Cache-first for Google Fonts CSS & font files + local assets so all 55+ fonts work offline after 1 visit
  if (url.startsWith('https://fonts.googleapis.com/') || url.startsWith('https://fonts.gstatic.com/') || url.startsWith(self.location.origin)) {
    event.respondWith(
      caches.match(event.request).then((cached) => {
        if (cached) return cached;
        return fetch(event.request).then((resp) => {
          if (resp && (resp.status === 200 || resp.type === 'opaque')) {
            const clone = resp.clone();
            caches.open(CACHE_NAME).then((c) => c.put(event.request, clone));
          }
          return resp;
        }).catch(() => cached);
      })
    );
  }
});
