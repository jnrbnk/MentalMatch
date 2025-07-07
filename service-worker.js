const CACHE_NAME = 'mentalmatch-v1-final';
// Adicione aqui todos os arquivos que compõem seu aplicativo
const urlsToCache = [
  '/',
  'index.html',
  'manifest.json',
  'https://cdn.tailwindcss.com',
  'https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Kalam:wght@400;700&display=swap',
  'https://storage.googleapis.com/gemini-prod/images/23312013-1d0c-483c-965a-2e3828a2a469',
  'https://storage.googleapis.com/gemini-prod/images/85532a4e-0b3c-4235-961f-a5f187a54823'
];

// Evento de instalação: armazena os arquivos em cache
self.addEventListener('install', event => {
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => {
        console.log('Cache aberto');
        return cache.addAll(urlsToCache);
      })
  );
});

// Evento de busca: serve os arquivos do cache se disponíveis
self.addEventListener('fetch', event => {
  event.respondWith(
    caches.match(event.request)
      .then(response => {
        // Se o arquivo estiver no cache, retorna ele
        if (response) {
          return response;
        }
        // Senão, busca na rede
        return fetch(event.request);
      }
    )
  );
});
