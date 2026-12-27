// Doctrinology: yazılardaki etkileşimli motorlar. Hepsi aynı küçük iskeleti kullanır:
// kaydırıcılar (c), her değişiklikte çalışan çizim (draw) ve ortak grafik parçaları.
const nf=(v,d=0)=>Number(v).toLocaleString('tr-TR',{maximumFractionDigits:d,minimumFractionDigits:0});
const pct=(v,d=0)=>'%'+nf(v,d);
const C1='var(--c1)',C2='var(--c2)';
const pow=n=>'10'+[...String(n)].map(d=>d==='-'?'⁻':'⁰¹²³⁴⁵⁶⁷⁸⁹'[d]).join('');
const clamp=(v,a,b)=>Math.min(b,Math.max(a,v));

// Büyük süreleri okunur biçimde yazar (saniye cinsinden)
function dur(s){
  const Y=31557600;
  if(s<1)return s<.001?'bir milisaniyeden kısa':nf(s*1000)+' milisaniye';
  if(s<60)return nf(s,1)+' saniye';if(s<3600)return nf(s/60,1)+' dakika';if(s<86400)return nf(s/3600,1)+' saat';
  if(s<Y)return nf(s/86400)+' gün';return years(s/Y);
}
function years(y){return y<1?nf(Math.max(1,y*12))+' ay':y<1e4?nf(y,y<10?1:0)+' yıl':y<1e6?nf(y/1e3)+' bin yıl':y<1e9?nf(y/1e6)+' milyon yıl':nf(y/1e9)+' milyar yıl'}

function engine(o){return el=>{
  const v={};o.c.forEach(c=>v[c.k]=c.v);
  el.classList.add('mx');
  el.innerHTML=`<div class="ehead"><b>${o.t}</b><small>${o.n}</small></div><div class="fe"><div class="mxc">${o.c.map(c=>`<label class="rng"><div><span>${c.l}</span><output data-o="${c.k}"></output></div><input type="range" data-k="${c.k}" min="${c.min}" max="${c.max}" step="${c.step||1}" value="${c.v}"></label>`).join('')}${o.p?`<div class="mxp">${o.p.map((p,i)=>`<button type="button" class="chip" data-p="${i}">${p.l}</button>`).join('')}</div>`:''}<div class="verdict" aria-live="polite" data-vd></div></div><div class="mxo"><small data-l></small><div class="big" data-b></div><div class="plot" data-g></div></div></div>`;
  const q=s=>el.querySelector(s),g=q('[data-g]');
  const draw=()=>{
    o.c.forEach(c=>{const s=(c.f||nf)(v[c.k]);q(`[data-o="${c.k}"]`).textContent=s;q(`[data-k="${c.k}"]`).setAttribute('aria-valuetext',s)});
    const r=o.draw(v,g);
    q('[data-l]').textContent=r.l;q('[data-b]').textContent=r.b;
    const d=q('[data-vd]');d.className='verdict v'+r.s;d.textContent=r.t;
  };
  o.c.forEach(c=>q(`[data-k="${c.k}"]`).oninput=e=>{v[c.k]=+e.target.value;draw()});
  (o.p||[]).forEach((p,i)=>q(`[data-p="${i}"]`).onclick=()=>{Object.assign(v,p.v);for(const k in p.v)q(`[data-k="${k}"]`).value=p.v[k];draw()});
  let w=0;new ResizeObserver(()=>{if(Math.abs(g.clientWidth-w)>2){w=g.clientWidth;draw()}}).observe(g);
  draw();
}}

// Yatay çubuklar: [{l:etiket,v:değer,x:metin,c:renk}] ya da parçalı {l,x,parts:[{v,c}]}
function bars(g,rows,max){
  const m=max||Math.max(...rows.map(r=>r.parts?r.parts.reduce((s,p)=>s+p.v,0):r.v),1e-9);
  g.innerHTML=`<div class="hbs">${rows.map(r=>`<div class="hbr"><div><span>${r.l}</span><b>${r.x}</b></div><i class="trk">${(r.parts||[r]).map(p=>`<i title="${p.n||r.l}" style="width:${clamp(p.v/m*100,0,100)}%;background:${p.c||C1}"></i>`).join('')}</i></div>`).join('')}</div>`;
}
const legend=a=>`<div class="lgd">${a.map(s=>`<span><i style="background:${s.c}"></i>${s.n}</span>`).join('')}</div>`;

// Çizgi grafiği: ince çizgiler, silik ızgara, imleçle okunan değerler
function lines(g,o){
  const W=Math.max(240,g.clientWidth||320),H=210,L=o.pad||38,R=10,T=10,B=26,[x0,x1]=o.x,[y0,y1]=o.y;
  const X=x=>L+(x-x0)/(x1-x0)*(W-L-R),Y=y=>H-B-(clamp(y,y0,y1)-y0)/(y1-y0)*(H-T-B);
  const path=p=>p.map((d,i)=>(i?'L':'M')+X(d[0]).toFixed(1)+' '+Y(d[1]).toFixed(1)).join('');
  g.innerHTML=`<svg viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" role="img" aria-label="${o.a}">
  ${o.yt.map(t=>`<path d="M${L} ${Y(t)}H${W-R}" stroke="var(--line)"/><text x="${L-6}" y="${Y(t)+4}" text-anchor="end">${o.yf(t)}</text>`).join('')}
  ${o.xt.map(t=>`<text x="${X(t)}" y="${H-6}" text-anchor="${t===x1?'end':'middle'}">${o.xf(t)}</text>`).join('')}
  ${(o.h||[]).map(h=>`<path d="M${L} ${Y(h.y)}H${W-R}" stroke="var(--mute)" stroke-dasharray="4 4"/><text x="${W-R}" y="${Y(h.y)-5}" text-anchor="end">${h.n}</text>`).join('')}
  ${o.s.map(s=>`<path d="${path(s.p)}" fill="none" stroke="${s.c}" stroke-width="2" stroke-linejoin="round"/>`).join('')}
  ${(o.m||[]).map(m=>`<circle cx="${X(m[0])}" cy="${Y(m[1])}" r="5" fill="${m[2]||C1}" stroke="var(--soft)" stroke-width="2"/>`).join('')}
  <path data-x d="M0 ${T}V${H-B}" stroke="var(--mute)" visibility="hidden"/></svg>${o.s.length>1?legend(o.s):''}<div class="tip" hidden></div>`;
  const svg=g.querySelector('svg'),tip=g.querySelector('.tip'),cur=g.querySelector('[data-x]');
  svg.onpointermove=e=>{const b=svg.getBoundingClientRect(),px=(e.clientX-b.left)*W/b.width,x=clamp(x0+(px-L)/(W-L-R)*(x1-x0),x0,x1);
    const near=p=>p.reduce((a,d)=>Math.abs(d[0]-x)<Math.abs(a[0]-x)?d:a),n=near(o.s[0].p);
    cur.setAttribute('transform',`translate(${X(n[0])} 0)`);cur.setAttribute('visibility','visible');
    tip.hidden=false;tip.innerHTML=`<b>${o.xl(n[0])}</b>${o.s.map(s=>`<span><i style="background:${s.c}"></i>${s.n}: ${(o.tf||o.yf)(near(s.p)[1])}</span>`).join('')}`;
    const tw=tip.offsetWidth,cx=X(n[0])/W*b.width;tip.style.left=clamp(cx>b.width/2?cx-tw-10:cx+10,0,b.width-tw)+'px'};
  svg.onpointerleave=()=>{tip.hidden=true;cur.setAttribute('visibility','hidden')};
}
const seq=(a,b,n,f)=>Array.from({length:n+1},(_,i)=>{const x=a+(b-a)*i/n;return [x,f(x)]});

/* ---------- 1. taklit motoru ---------- */
const CORPUS=`makine cümleyi kurar ama cümlenin ne demek istediğini bilmez . insan cümleyi kurar ve sonra söylediğine pişman olur . makine bir kelimeden sonra hangi kelimenin geldiğini sayar . insan bir kelimeden sonra susmayı da seçebilir . çocuk bir kelimeyi duyar ve onu bin kez dener . makine bin cümle okur ve en olası kelimeyi seçer . düşünmek en olası kelimeyi seçmek değildir . düşünmek bir soruyu yanlış bulmaktır . iyi bir soru bin cümle kadar değerlidir . insan bir soruyu yıllarca taşır ve sonra cevabı bir sabah bulur . makine cevabı hemen verir ama soruyu taşımaz . çocuk soruyu sorar ve cevabı dinlemeden koşar . iyi bir cevap yeni bir soru doğurur . makine bir cevap verir ve bekler . insan bekler ve bu bekleyişten sıkılır . dil bir oyundur ama oyunu oynayan bir şey ister . insan bir şey ister ve onu söylemek için dil arar . makine dil bulur ama bir şey istemez . bir şey istemek düşünmenin yarısıdır . yanlış bir cümle bazen iyi bir soru doğurur . makine yanlış bir cümleyi de güvenle söyler . insan güvenle söylediği cümleden sonra şüphe eder . şüphe etmek düşünmenin öteki yarısıdır .`.split(' ');
function taklit(el){
  let n=1;const rnd=a=>a[Math.floor(Math.random()*a.length)];
  el.classList.add('mx');
  el.innerHTML=`<div class="ehead"><b>Taklit motoru</b><small>Yalnızca ${CORPUS.filter(w=>w!=='.').length} kelimelik bir metni sayarak öğrendi</small></div>
  <div class="mxp" role="group" aria-label="Hafıza uzunluğu">${[1,2,3].map(k=>`<button type="button" class="chip" data-n="${k}">${k} kelime hatırlasın</button>`).join('')}</div>
  <p class="say" aria-live="polite"></p>
  <div class="row"><button type="button" class="btn acc">Yeni cümle kur</button></div><div class="verdict v1"></div>`;
  const starts=()=>CORPUS.map((w,i)=>i).filter(i=>i===0||CORPUS[i-1]==='.');
  const gen=()=>{
    const s=rnd(starts());let out=CORPUS.slice(s,s+n);
    while(out.length<22&&out[out.length-1]!=='.'){const k=out.slice(-n).join(' '),nx=[];
      for(let i=0;i+n<CORPUS.length;i++)if(CORPUS.slice(i,i+n).join(' ')===k)nx.push(CORPUS[i+n]);
      if(!nx.length)break;out.push(rnd(nx))}
    out=out.filter(w=>w!=='.');
    let best=0;for(let i=0;i<out.length;i++)for(let j=0;j<CORPUS.length;j++){let k=0;while(i+k<out.length&&out[i+k]===CORPUS[j+k])k++;best=Math.max(best,k)}
    const t=out.join(' ');el.querySelector('.say').textContent=t[0].toLocaleUpperCase('tr')+t.slice(1)+'.';
    el.querySelector('.verdict').textContent=best>=out.length?`Bu ${out.length} kelimenin tamamı kaynak metinden birebir alındı. Hafıza uzadıkça cümle düzelir, ama makine ezbere döner.`:`${out.length} kelimenin en uzun ezber parçası ${best} kelime. Cümle yeni, ama makinenin ne dediğinden haberi yok.`;
  };
  el.querySelectorAll('[data-n]').forEach(b=>b.onclick=()=>{n=+b.dataset.n;el.querySelectorAll('[data-n]').forEach(x=>x.setAttribute('aria-pressed',x===b));gen()});
  el.querySelector('.btn').onclick=gen;el.querySelector('[data-n="1"]').click();
}

/* ---------- 2. yazı hızı ---------- */
function yaziHizi(el){
  const S='Bugün hava çok güzel, kahveni bitirince biraz yürüyelim, dün olanları da sana yolda anlatırım.',n=S.split(' ').length;
  const R=[['El yazısını çözen arayüz (2021)',18],['Düşünceyle klavye',22],['Konuşmayı çözen arayüz (2023)',62],['Gündelik konuşma',160]];
  el.classList.add('mx');
  el.innerHTML=`<div class="ehead"><b>Aynı cümle, dört hız</b><small>Hızlar yazıda anılan çalışmalardan, gerçek zamanlı</small></div>${R.map((r,i)=>`<div class="wpm"><div><span>${r[0]}</span><b>${r[1]} kelime/dk</b></div><p data-r="${i}"></p></div>`).join('')}<div class="row"><button type="button" class="btn acc">Başlat</button></div><div class="verdict v1">Cümle ${n} kelime. Gündelik konuşmada ${nf(n/160*60,1)} saniye, düşünceyle klavyede ${nf(n/22*60)} saniye sürüyor.</div>`;
  const P=[...el.querySelectorAll('[data-r]')],B=el.querySelector('.btn');let raf=0;
  const show=t=>{let on=false;R.forEach((r,i)=>{const T=n/r[1]*60,f=Math.min(1,t/T);if(f<1)on=true;P[i].textContent=S.slice(0,Math.floor(S.length*f))+(f<1?'▌':'')});return on};
  show(1e9);
  B.onclick=()=>{cancelAnimationFrame(raf);B.textContent='Baştan al';const t0=performance.now();const f=()=>{if(el.isConnected&&show((performance.now()-t0)/1000))raf=requestAnimationFrame(f)};f()};
}

/* ---------- 3. kaydırıcılı motorlar ---------- */
const denetim=engine({t:'Kaç hata gözden kaçar?',n:'10.000 karar üzerinden',c:[
  {k:'a',l:'Yapay zekânın isabeti',min:80,max:99.5,step:.5,v:95,f:v=>pct(v,1)},{k:'h',l:'Uzmanın hataları yakalama oranı',min:0,max:100,step:5,v:90,f:v=>pct(v)}],
  p:[{l:'Dikkatli uzman',v:{a:95,h:90}},{l:'Körelmiş uzman, daha iyi makine',v:{a:99,h:30}}],
  draw(v,g){const e=1e4*(100-v.a)/100,m=e*(100-v.h)/100;
    bars(g,[{l:'Makinenin hatası',v:e,x:nf(e),c:C1},{l:'Uzmanın yakaladığı',v:e-m,x:nf(e-m),c:C1},{l:'Kimsenin görmediği',v:m,x:nf(m),c:C2}],2000);
    return {l:'Gözden kaçan hata',b:nf(m),s:m>60?2:m>20?1:0,t:m>50&&v.a>=98?'Makine çok isabetli, ama denetim zayıf. Yüzde 95 isabetli makine ile dikkatli uzmandan (50 hata) daha kötü bir sonuç.':m<=20?'Güçlü denetim, makinenin kalan hatalarını da büyük ölçüde temizliyor.':'Hataları sıfıra yaklaştıran tek şey makine değil, onu yakalayabilen uzman.'}}});

const fuzyon=engine({t:'Kendi füzyon santraliniz',n:'Basitleştirilmiş enerji hesabı',c:[
  {k:'q',l:'Plazma kazancı (Q)',min:.5,max:50,step:.1,v:4.1,f:v=>nf(v,1)},{k:'h',l:'Isıtmanın verimi',min:.7,max:60,step:.1,v:.7,f:v=>pct(v,1)},{k:'e',l:'Isıyı elektriğe çevirme',min:20,max:50,v:40,f:v=>pct(v)}],
  p:[{l:'2025 lazer rekoru',v:{q:4.1,h:.7,e:40}},{l:'Umulan santral',v:{q:25,h:40,e:40}}],
  draw(v,g){const p=v.h,f=p*v.q,o=(f+p)*v.e/100,need=100/(v.h*v.e/100)-1;
    bars(g,[{l:'Şebekeden çekilen',v:100,x:'100',c:C2},{l:'Plazmaya ulaşan',v:p,x:nf(p,1)},{l:'Füzyondan çıkan ısı',v:f,x:nf(f,1)},{l:'Elde edilen elektrik',v:o,x:nf(o,1)}]);
    const net=o-100;return {l:'Şebekeden çekilen 100 birime karşılık net',b:(net>0?'+':net<0?'−':'')+nf(Math.abs(net),1),s:net>100?0:net>0?1:2,
    t:net<=0?`Plazma kazançlı olsa da santral zararda. Bu verimlerle başabaş için Q en az ${nf(need,need<100?1:0)} olmalı.`:net<=100?'Santral artıya geçti, ama mıknatıs, pompa ve soğutmanın payı bu hesapta yok.':'Şebekeye satacak elektrik var. Asıl sorun artık bunu yıllarca, duvarı eskitmeden sürdürmek.'}}});

const nukleer=engine({t:'Santralin elektriği kaça mal olur?',n:'40 yıl işletme, yüzde 90 çalışma varsayımı',c:[
  {k:'c',l:'Yapım bedeli (kilovat başına)',min:2500,max:12000,step:250,v:6000,f:v=>nf(v)+' $'},{k:'y',l:'İnşaat süresi',min:4,max:16,v:6,f:v=>v+' yıl'},{k:'r',l:'Yıllık faiz',min:1,max:12,step:.5,v:2,f:v=>pct(v,1)}],
  p:[{l:'Sabırlı para',v:{c:6000,y:6,r:2}},{l:'Aynı reaktör, pahalı para',v:{c:6000,y:12,r:8}}],
  draw(v,g){const r=v.r/100,h=7884,base=v.c/40/h*1000,cap=v.c*(1+r)**(v.y/2)*r/(1-(1+r)**-40)/h*1000,op=25,t=cap+op,i=cap-base;
    bars(g,[{l:'Yakıt ve işletme',v:op,x:nf(op)+' $',c:C1},{l:'Yapım bedeli',v:base,x:nf(base)+' $',c:C1},{l:'Faiz',v:i,x:nf(i)+' $',c:C2}],Math.max(120,i));
    return {l:'Megavatsaat başına yaklaşık maliyet',b:nf(t)+' $',s:t<70?0:t<110?1:2,t:i>base+op?`Faturada faizin payı yüzde ${nf(i/t*100)}. Santral değil, para pahalı.`:'Faiz düşük ve şantiye kısa olduğunda nükleer rekabet edebiliyor.'}}});

const sebeke=engine({t:'Bir günün şebekesi',n:'Örnek bir şehir, temsili eğriler',c:[
  {k:'s',l:'Güneşin günlük tüketimdeki payı',min:0,max:100,step:5,v:40,f:v=>pct(v)},{k:'d',l:'Depolama (günlük tüketime oranı)',min:0,max:50,step:5,v:0,f:v=>pct(v)}],
  draw(v,g){const D=h=>62+14*Math.exp(-((h-9)**2)/8)+34*Math.exp(-((h-20)**2)/9)-14*Math.exp(-((h-4)**2)/10),B=h=>h>6&&h<19?Math.sin(Math.PI*(h-6)/13)**1.4:0;
    const N=96,hs=Array.from({length:N+1},(_,i)=>i/4),sum=f=>hs.slice(0,N).reduce((s,h)=>s+f(h)/4,0),TD=sum(D),k=TD*v.s/100/sum(B),cap=TD*v.d/100;
    let st=0,waste=0;const sol=hs.map(h=>[h,k*B(h)]),net=hs.map(h=>{let r=D(h)-k*B(h);if(r<0){const c=Math.min(-r/4,cap-st);st+=c;waste+=-r/4-c;r=0}return [h,r]});
    // depodaki enerji akşam tepesini keser
    if(st>0){let lo=0,hi=200;for(let i=0;i<40;i++){const m=(lo+hi)/2,u=net.filter(p=>p[0]>=16).reduce((s,p)=>s+Math.max(0,p[1]-m)/4,0);u>st?lo=m:hi=m}net.forEach(p=>{if(p[0]>=16)p[1]=Math.min(p[1],hi)})}
    lines(g,{a:'Gün boyunca talep, güneş üretimi ve başka kaynaklardan karşılanan kısım',x:[0,24],y:[0,Math.max(120,Math.ceil(k/40)*40)],xt:[0,6,12,18,24],yt:[0,40,80,120],xf:h=>h+':00',yf:nf,xl:h=>`${Math.floor(h)}:${String(Math.round(h%1*60)).padStart(2,'0')}`,s:[{n:'Güneş',c:C2,p:sol},{n:'Diğer kaynaklar',c:C1,p:net},{n:'Talep',c:'var(--mute)',p:hs.map(h=>[h,D(h)])}]});
    const w=k?waste/(TD*v.s/100)*100:0,pk=Math.max(...net.map(p=>p[1]));
    return {l:'Kullanılamayan güneş',b:pct(w),s:w>25?2:w>3?1:0,t:w>3?`Öğlen fazlası gidecek yer bulamıyor. Akşam tepesinde diğer santrallere düşen yük hâlâ ${nf(pk)} birim.`:v.d>0?`Depo öğlen fazlasını akşama taşıyor, tepe yük ${nf(pk)} birime iniyor. Ama yalnızca bu şehirde ve yalnızca bugün için.`:`Fazla üretim yok denecek kadar az, ama güneş batınca yükü yine diğer santraller taşıyor: ${nf(pk)} birim.`}}});

const perde=engine({t:'Perdeyi çek, sonra bırak',n:'Temsili model, iklim tahmini değildir',c:[
  {k:'a',l:'Başlangıç yılı',min:2030,max:2070,step:5,v:2035,f:String},{k:'b',l:'Durma yılı',min:2040,max:2120,step:5,v:2075,f:v=>v>=2120?'hiç':String(v)},{k:'e',l:'Emisyonların etkisi (on yılda)',min:0,max:.4,step:.05,v:.25,f:v=>'+'+nf(v,2)+' °C'}],
  draw(v,g){const b=v.b>=2120?9999:Math.max(v.b,v.a),T=y=>1.4+v.e*(y-2025)/10,M=y=>y<v.a?0:y<=b?Math.min(1.2,.05*(y-v.a)):Math.min(1.2,.05*(b-v.a))*Math.exp(-(y-b)/7),P=y=>T(y)-M(y);
    lines(g,{a:'Perdeli ve perdesiz sıcaklık artışı',x:[2025,2120],y:[0,5],xt:[2025,2050,2075,2100],yt:[0,1,2,3,4,5],xf:String,yf:nf,tf:x=>'+'+nf(x,1)+' °C',xl:y=>String(Math.round(y)),s:[{n:'Perdesiz',c:C2,p:seq(2025,2120,95,T)},{n:'Perdeyle',c:C1,p:seq(2025,2120,95,P)}]});
    if(b>9000)return {l:'2120’de perdenin sakladığı ısınma',b:nf(M(2120),1)+' °C',s:1,t:'Program hiç durmazsa sıcaklık düşük kalır. Ama bu, her yeni kuşağın aynı işi aksatmadan sürdürmesi demek.'};
    const j=P(b+20)-P(b);return {l:'Durduktan sonraki 20 yılda ısınma',b:'+'+nf(j,1)+' °C',s:j>1?2:j>.5?1:0,t:j>.5?'Saklanan ısınma birkaç on yılda geri geliyor. Normalde bir yüzyıla yayılacak değişim, tek kuşağa sığıyor.':'Kısa süren ya da emisyonların durduğu bir dünyada sıçrama daha küçük kalıyor.'}}});

const karbon=engine({t:'Karbonun faturası',n:'Miktar × ton başına bedel',c:[
  {k:'g',l:'Yılda toplanacak CO₂',min:.5,max:12,step:.25,v:5,f:v=>nf(v,2)+' milyar ton'},{k:'c',l:'Ton başına bedel',min:10,max:800,step:10,v:200,f:v=>nf(v)+' $'}],
  p:[{l:'Ormanla (50 $)',v:{c:50}},{l:'Karışık (200 $)',v:{c:200}},{l:'Havadan yakalama (600 $)',v:{c:600}}],
  draw(v,g){const t=v.g*v.c;bars(g,[{l:'Sizin faturanız',v:t,x:nf(t)+' milyar $',c:C2},{l:'Bugün elektrik şebekelerine harcanan',v:400,x:'400 milyar $'},{l:'Gelişen ülkelerin uyum ihtiyacı',v:310,x:'310 milyar $'}]);
    return {l:'Yıllık fatura',b:t>=1000?nf(t/1000,1)+' trilyon $':nf(t)+' milyar $',s:t>1500?2:t>400?1:0,t:`Dünyadaki herkese bölünürse kişi başına yılda ${nf(t/8.2)} dolar. ${v.c<=60?'Ucuz yol ormandan geçiyor, ama orman yanabilir.':'Soru, bu payın gerçekten herkese eşit bölünüp bölünmeyeceği.'}`}}});

const gompertz=engine({t:'Yaşlanmanın saati',n:'Gompertz yasasına dayanan sade model',c:[
  {k:'r',l:'Her yaşta ölüm riskini azalt',min:0,max:75,step:5,v:50,f:v=>pct(v)},{k:'d',l:'Riskin ikiye katlanma süresi',min:8,max:12,step:.25,v:8,f:v=>nf(v,2)+' yıl'}],
  p:[{l:'Riski yarıya indir',v:{r:50,d:8}},{l:'Saati yavaşlat',v:{r:0,d:10}}],
  draw(v,g){const S=(a,d,h)=>Math.exp(-h*d/Math.LN2*(2**((a-30)/d)-1)),h=.000671,med=(d,h)=>30+d*Math.log2(1+Math.LN2**2/(h*d)),k=h*(1-v.r/100),m=med(v.d,k),z=med(8,h);
    lines(g,{a:'Yaşa göre hayatta kalanların oranı',x:[30,120],y:[0,100],xt:[30,60,90,120],yt:[0,50,100],xf:nf,yf:pct,xl:a=>nf(a)+' yaş',s:[{n:'Bugün',c:'var(--mute)',p:seq(30,120,90,a=>100*S(a,8,h))},{n:'Müdahaleyle',c:C1,p:seq(30,120,90,a=>100*S(a,v.d,k))}]});
    const e=m-z;return {l:'İnsanların yarısının ulaştığı yaş',b:nf(m),s:e>12?0:1,t:e<.5?'Bugünkü düzen: risk her sekiz yılda bir ikiye katlanıyor.':v.d===8?`Risk yüzde ${v.r} azaldı, ömür yalnızca ${nf(e)} yıl uzadı. Saat aynı hızla işliyor.`:`Ömür ${nf(e)} yıl uzadı. Saatin hızına küçük bir dokunuş, riskin büyük bir kısmını silmek kadar etkili.`}}});

const emeklilik=engine({t:'Emekliliğin üç düğmesi',n:'Durağan nüfus varsayımı, faiz yok',c:[
  {k:'o',l:'Ortalama ömür',min:70,max:110,v:80,f:v=>v+' yaş'},{k:'e',l:'Emeklilik yaşı',min:55,max:85,v:62,f:v=>v+' yaş'},{k:'m',l:'Emekli maaşı / çalışan maaşı',min:40,max:80,step:5,v:60,f:v=>pct(v)}],
  p:[{l:'Bugün',v:{o:80,e:62,m:60}},{l:'Yüz yıllık ömür',v:{o:100,e:62,m:60}}],
  draw(v,g){const w=v.e-22,r=Math.max(0,v.o-v.e),p=v.m*r/w,ok=(v.o+22*.45)/1.45;
    bars(g,[{l:'Okul ve gençlik',v:22,x:'22 yıl',c:'var(--mute)'},{l:'Çalışma',v:w,x:w+' yıl',c:C1},{l:'Emeklilik',v:r,x:r+' yıl',c:C2}],70);
    return {l:'Her maaştan kesilmesi gereken prim',b:pct(p),s:p>40?2:p>28?1:0,t:p>28?`Bugünkü dengeye (yaklaşık %27) dönmek için emeklilik yaşının ${nf(ok)} olması, maaşın düşmesi ya da primin artması gerekir.`:'Bu ayarlarla sistem dengede. Ömrü uzatıp yeniden deneyin.'}}});

const kuantumYaris=engine({t:'Kapıların ardında ödülü aramak',n:'Varsayım: yonga başına saniyede 1 milyar, kuantumda 10 bin adım',c:[
  {k:'n',l:'Kapı sayısı',min:6,max:24,v:12,f:pow},{k:'c',l:'Klasik tarafta çalışan yonga',min:0,max:6,v:3,f:v=>nf(10**v)}],
  draw(v,g){const K=n=>10**n/2/(1e9*10**v.c),Q=n=>Math.PI/4*10**(n/2)/1e4,lg=f=>n=>Math.log10(f(n)),k=K(v.n),q=Q(v.n);
    const lab={'-12':'','-6':'1 µs',0:'1 sn',6:'12 gün',12:'32 bin yıl'};
    lines(g,{pad:62,a:'Kapı sayısına göre arama süresi',x:[6,24],y:[-12,14],xt:[6,12,18,24],yt:[-6,0,6,12],xf:pow,yf:t=>lab[t],tf:t=>dur(10**t),xl:n=>pow(Math.round(n))+' kapı',s:[{n:'Klasik',c:C2,p:seq(6,24,18,lg(K))},{n:'Kuantum',c:C1,p:seq(6,24,18,lg(Q))}],m:[[v.n,Math.log10(k),C2],[v.n,Math.log10(q),C1]]});
    return {l:q<k?'Kuantum kazandı':'Klasik kazandı',b:dur(Math.min(q,k)),s:q<k?0:1,t:`Klasik: ${dur(k)}. Kuantum: ${dur(q)}. ${q<k?'Sorun yeterince büyüyünce kuantum öne geçiyor, ama bakın o noktada süre ne kadar uzun.':'Daha az adım atan makine, her adımı yavaş olduğu için kaybediyor.'}`}}});

const mosca=engine({t:'Geç kaldınız mı?',n:'Mosca eşitsizliği',c:[
  {k:'x',l:'Veriniz kaç yıl gizli kalmalı?',min:0,max:50,v:15,f:v=>v+' yıl'},{k:'y',l:'Sistemlerinizi yenilemek kaç yıl sürer?',min:1,max:20,v:7,f:v=>v+' yıl'},{k:'z',l:'Kuantum bilgisayara kaç yıl var? (tahmininiz)',min:3,max:40,v:15,f:v=>v+' yıl'}],
  p:[{l:'Kredi kartı',v:{x:3}},{l:'Sağlık kaydı',v:{x:50}}],
  draw(v,g){const d=v.x+v.y-v.z;bars(g,[{l:'Gizlilik + geçiş',x:(v.x+v.y)+' yıl',parts:[{v:v.y,c:C1,n:'Geçiş'},{v:v.x,c:C2,n:'Gizlilik'}]},{l:'Kuantuma kalan',x:v.z+' yıl',v:v.z,c:'var(--mute)'}],70);g.insertAdjacentHTML('beforeend',legend([{n:'Geçiş',c:C1},{n:'Gizlilik',c:C2}]));
    return {l:d>0?'Açıkta kalan süre':'Güvenlik payı',b:Math.abs(d)+' yıl',s:d>0?2:d>-5?1:0,t:d>0?`Geçişe bugün başlasanız bile verinizin bir kısmı ${d} yıl boyunca açılabilir durumda olacak.`:d===0?'Tam sınırdasınız. Geçişte bir yıllık gecikme, açık demek.':'Şimdilik payınız var. Geçişi ertelerseniz bu pay her yıl bir yıl azalır.'}}});

const hata=engine({t:'Büyüdükçe iyileşen mi, kötüleşen mi?',n:'Yaklaşık yüzey kodu modeli, eşik %1',c:[
  {k:'p',l:'Fiziksel hata oranı',min:.1,max:1.6,step:.02,v:.46,f:v=>pct(v,2)},{k:'d',l:'Izgara boyutu',min:3,max:41,step:2,v:7,f:v=>v+' × '+v}],
  p:[{l:'Willow’a yakın',v:{p:.46,d:7}},{l:'Eşiğin üstü',v:{p:1.3,d:15}}],
  draw(v,g){const E=(d,p)=>Math.min(.5,.03*p**((d+1)/2)),e=E(v.d,v.p),q=2*v.d*v.d-1,sup=n=>n===0?'1':pow(n);
    lines(g,{pad:48,a:'Izgara boyutuna göre mantıksal hata',x:[3,41],y:[-14,0],xt:[3,11,21,31,41],yt:[-12,-8,-4,0],xf:nf,yf:sup,tf:t=>dun(10**t),xl:d=>Math.round(d)+' × '+Math.round(d),s:[{n:'Mantıksal hata',c:v.p<1?C1:C2,p:seq(3,41,19,d=>Math.log10(E(d,v.p)))}],h:[{y:-10,n:'yararlı kimya için gereken düzey'}],m:[[v.d,Math.log10(e),v.p<1?C1:C2]]});
    return {l:`${nf(q)} fiziksel kübitle 1 güvenilir kübit, hata`,b:dun(e),s:v.p>=1?2:e>1e-10?1:0,t:v.p>=1?'Eşiğin üstündesiniz: Kübit ekledikçe hata artıyor. Bu makineyi büyütmek onu bozuyor.':e>1e-10?'Eşiğin altındasınız: Her büyütmede hata azalıyor, ama uzun hesaplar için henüz yetmiyor.':`Uzun hesaplara yetecek güvenilirlik. Bedeli, tek bir kübit için ${nf(q)} fiziksel kübit.`}}});
function dun(e){return e>=.001?pct(e*100,2):(e=>e>=1e9?nf(e/1e9)+' milyarda 1':e>=1e6?nf(e/1e6)+' milyonda 1':nf(e/1e3)+' binde 1')(Math.min(1/e,9.99e14))}

const yorunge=engine({t:'Uyduyu bırak ve unut',n:'Kaba mertebe, güneş etkinliğine göre çok değişir',c:[{k:'h',l:'Yükseklik',min:300,max:1200,step:10,v:550,f:v=>nf(v)+' km'}],
  p:[{l:'Uzay istasyonu',v:{h:410}},{l:'2009 çarpışması',v:{h:776}},{l:'1.200 km',v:{h:1200}}],
  draw(v,g){const T=[[300,.12],[400,1.4],[500,8],[600,28],[700,70],[800,140],[1000,1000],[1200,5000]],L=h=>{let i=0;while(i<T.length-2&&h>T[i+1][0])i++;const [a,b]=[T[i],T[i+1]],f=(h-a[0])/(b[0]-a[0]);return Math.log10(a[1])+f*(Math.log10(b[1])-Math.log10(a[1]))},y=10**L(v.h);
    const lab={'-1':'1 ay',0:'1 yıl',1:'10',2:'100',3:'1.000'},rd=y=>y<3?years(y):y<100?nf(Math.round(y/5)*5||5)+' yıl':nf(Math.round(y/50)*50)+' yıl';
    lines(g,{pad:46,a:'Yüksekliğe göre yörüngede kalma süresi',x:[300,1200],y:[-1.2,4],xt:[300,600,900,1200],yt:[-1,0,1,2,3],xf:h=>nf(h)+' km',yf:t=>lab[t],tf:t=>rd(10**t),xl:h=>nf(h)+' km',s:[{n:'Kalma süresi',c:C1,p:seq(300,1200,90,L)}],m:[[v.h,L(v.h),C2]]});
    return {l:'Kendiliğinden düşmesi yaklaşık',b:rd(y),s:y>100?2:y>5?1:0,t:y<=5?'Hava kalıntıları bu yörüngeyi temizliyor. Beş yıllık hedefe yakıtsız bile yaklaşılıyor.':y<=100?`Bugün ölen bir uydu yaklaşık ${rd(y)} daha trafikte kalır. Beş yıl kuralı için kendi motoruyla inmesi gerekir.`:'Burada bırakılan parça, onu bırakan şirketten, belki onu fırlatan devletten bile uzun yaşar.'}}});

const suPayi=engine({t:'Kişi başına düşen su',n:'Türkiye, 112 milyar m³ kullanılabilir potansiyel',c:[
  {k:'n',l:'Nüfus',min:60,max:110,v:86,f:v=>v+' milyon'},{k:'w',l:'Su miktarındaki değişim',min:-40,max:10,step:5,v:0,f:v=>(v>0?'+':v<0?'−':'')+'%'+Math.abs(v)}],
  p:[{l:'Bugün',v:{n:86,w:0}},{l:'Kurak gelecek',v:{n:90,w:-25}}],
  draw(v,g){const c=112e3*(1+v.w/100)/v.n;bars(g,[{l:'Sizin senaryonuz',v:c,x:nf(c)+' m³',c:C1},{l:'Su stresi eşiği',v:1700,x:'1.700 m³',c:'var(--mute)'},{l:'Su kıtlığı eşiği',v:1000,x:'1.000 m³',c:'var(--mute)'}],2100);
    return {l:'Kişi başına yılda',b:nf(c)+' m³',s:c<1000?2:c<1700?1:0,t:c<1000?'Su kıtlığı eşiğinin altı. Tarım, sanayi ve şehir aynı su için yarışmaya başlar.':c<1700?`Su stresi bölgesi. Kıtlık eşiğine ${nf(c-1000)} m³ kaldı.`:'Su stresi eşiğinin üstünde. Bu tablo bugünkü nüfusla mümkün değil.'}}});

const toprak=engine({t:'Tarlanın ömrü',n:'Oluşum hızı 500 yılda 1 cm varsayıldı',c:[
  {k:'k',l:'Verimli toprağın kalınlığı',min:10,max:100,step:5,v:30,f:v=>v+' cm'},{k:'e',l:'1 cm toprak kaç yılda gidiyor?',min:4,max:500,step:4,v:16,f:v=>v+' yıl'}],
  p:[{l:'Eğimli, çıplak tarla (temsili)',v:{e:4}},{l:'Türkiye ortalaması',v:{e:16}},{l:'Örtülü, teraslı (temsili)',v:{e:200}}],
  draw(v,g){const loss=1/v.e-1/500,y=loss>1e-6?v.k/loss:Infinity;
    lines(g,{a:'Yıllar içinde toprak kalınlığı',x:[0,500],y:[0,100],xt:[0,100,200,300,400,500],yt:[0,25,50,75,100],xf:nf,yf:nf,tf:t=>nf(t,1)+' cm',xl:t=>nf(t)+' yıl sonra',s:[{n:'Kalınlık',c:C1,p:seq(0,500,100,t=>Math.max(0,v.k-loss*t))}]});
    return {l:'Toprağın dayanacağı süre',b:y>1e4?'10 bin yıldan uzun':nf(y)+' yıl',s:y<150?2:y<1000?1:0,t:y<150?'Birkaç kuşak içinde kayaya varılıyor. Verim çok daha önce düşer.':y<1000?`İlk 100 yılda ${nf(loss*100,1)} cm gidiyor. Kayıp her yıl göze görünmeyecek kadar küçük, tehlikesi de bu.`:'Toprak neredeyse oluştuğu hızda harcanıyor. Aynı tarla, başka bir işleme biçimi.'}}});

const kusaklar=engine({t:'Yüz kişinin torunları',n:'Göç yok, yenilenme düzeyi 2,1',c:[{k:'f',l:'Kadın başına çocuk',min:.7,max:3,step:.01,v:1.42,f:v=>nf(v,2)}],
  p:[{l:'Güney Kore 0,80',v:{f:.8}},{l:'Türkiye 1,42',v:{f:1.42}},{l:'Türkiye 2001: 2,38',v:{f:2.38}}],
  draw(v,g){const r=v.f/2.1,n=['Bugünkü kuşak','Çocukları','Torunları','Torunlarının çocukları','Beşinci kuşak'].map((l,i)=>({l,v:100*r**i,x:nf(100*r**i),c:i===2?C2:C1}));bars(g,n);
    const t=100*r*r;return {l:'100 kişinin torun sayısı',b:nf(t),s:t<40?2:t<90?1:0,t:t<90?`Her 100 kişinin yerine ${nf(r*100)} kişi geliyor. Küçülme yavaş başlar, sonra katlanır.`:t<=112?'Nüfus kendini yeniliyor.':'Nüfus büyüyor. Yirmi beş yıl önceki Türkiye bu bölgedeydi.'}}});

const ucKol=engine({t:'Üç kolla denge aramak',n:'Avro bölgesi 2050 oranlarına dayanan sade hesap',c:[
  {k:'g',l:'Çalışma çağına eklenen insan (ek göç, katılım)',min:0,max:50,v:0,f:v=>(v?'+':'')+pct(v)},{k:'s',l:'Çalışmayı sürdüren 65 yaş üstü',min:0,max:40,v:0,f:v=>pct(v)},{k:'p',l:'Verimlilik artışı',min:0,max:50,v:0,f:v=>(v?'+':'')+pct(v)}],
  p:[{l:'Yalnızca göç',v:{g:46,s:0,p:0}},{l:'Üçü birlikte',v:{g:10,s:12,p:15}}],
  draw(v,g){const O=51,o=O*(1-v.s/100),w=100*(1+v.g/100)+O*v.s/100,b=o/w/(1+v.p/100)*100;
    bars(g,[{l:'2025',v:35,x:'35',c:'var(--mute)'},{l:'2050, hiçbir şey değişmezse',v:51,x:'51',c:C2},{l:'2050, sizin senaryonuz',v:b,x:nf(b,1),c:C1}],55);
    return {l:'100 çalışana düşen yük',b:nf(b,1),s:b<=35.4?0:b<43?1:2,t:b<=35.4?(v.s===0&&v.p===0?`Göçle hedefe vardınız, ama çalışma çağındaki nüfusu yüzde ${v.g} büyütmeniz gerekti. Üstelik onlar da yaşlanacak.`:'Bugünkü dengeye ulaştınız. Hiçbir kol sonuna kadar çekilmedi.'):`Bugünkü denge 35. Hâlâ ${nf(b-35,1)} puan var.`}}});

export const MOTORLAR={taklit,denetim,fuzyon,nukleer,sebeke,perde,karbon,gompertz,emeklilik,'yazi-hizi':yaziHizi,'kuantum-yaris':kuantumYaris,mosca,'hata-duzeltme':hata,yorunge,'su-payi':suPayi,toprak,kusaklar,'uc-kol':ucKol};
