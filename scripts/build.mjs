// docs/content içeriğinden sayfa iskeletlerini, site haritasını ve RSS'i yeniden üretir:  node scripts/build.mjs
import fs from 'node:fs';import path from 'node:path';import {fileURLToPath} from 'node:url';
import {genAll} from '../docs/assets/gen.js';
const docs=path.join(path.dirname(fileURLToPath(import.meta.url)),'..','docs');
const read=p=>JSON.parse(fs.readFileSync(path.join(docs,p),'utf8'));
const files=genAll(read('content/site.json'),read('content/index.json'));
// Yayından kalkan yazıların ve yazarların eski sayfaları silinir
for(const k of ['yazi','yazarlar']){
  const dir=path.join(docs,k);
  for(const e of fs.existsSync(dir)?fs.readdirSync(dir,{withFileTypes:true}):[])if(e.isDirectory()&&!files[`${k}/${e.name}/index.html`])fs.rmSync(path.join(dir,e.name),{recursive:true});
}
for(const [p,c] of Object.entries(files)){const f=path.join(docs,p);fs.mkdirSync(path.dirname(f),{recursive:true});fs.writeFileSync(f,c)}
console.log(Object.keys(files).length+' dosya üretildi');
