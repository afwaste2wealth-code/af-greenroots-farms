const CACHE='af-greenroots-farms-shell-v21';
const FILES=['./','./index.html','./app.js','./manifest.webmanifest','./greenroots-icon.svg'];
self.addEventListener('install',event=>{
  event.waitUntil((async()=>{
    const cache=await caches.open(CACHE);
    try{await cache.addAll(FILES);}catch(error){console.warn('GreenRoots shell cache incomplete:',error);}
    await self.skipWaiting();
  })());
});
self.addEventListener('activate',event=>{
  event.waitUntil((async()=>{
    const keys=await caches.keys();
    await Promise.all(keys.filter(key=>key.startsWith('af-greenroots-farms-shell-')&&key!==CACHE).map(key=>caches.delete(key)));
    await self.clients.claim();
  })());
});
self.addEventListener('fetch',event=>{
  const request=event.request;
  if(request.method!=='GET')return;
  const url=new URL(request.url);
  if(url.origin!==self.location.origin)return;
  event.respondWith((async()=>{
    try{
      const response=await fetch(request);
      if(response&&response.ok){
        const copy=response.clone();
        event.waitUntil(caches.open(CACHE).then(cache=>cache.put(request,copy)).catch(error=>console.warn('GreenRoots cache write:',error)));
      }
      return response;
    }catch(error){
      const cache=await caches.open(CACHE);
      const cached=await cache.match(request);
      if(cached)return cached;
      if(request.mode==='navigate')return (await cache.match('./index.html'))||new Response('GreenRoots is offline and this page is not cached yet.',{status:503,headers:{'Content-Type':'text/plain;charset=utf-8'}});
      return new Response('',{status:504,statusText:'Offline'});
    }
  })());
});
