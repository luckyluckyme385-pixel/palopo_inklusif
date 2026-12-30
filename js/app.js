const $=id=>document.getElementById(id);
const esc=v=>String(v).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const yn=v=>v?'Ada':'Tidak ada';
const link=d=>`<a href="detail-audit.html?id=${d.id}">${esc(d.n)}</a>`;
const avg=a=>(a.reduce((s,d)=>s+d.s,0)/a.length).toFixed(2);
function saved(){try{return JSON.parse(localStorage.getItem('audit'))||[]}catch{return[]}}

const pages={
  index(data){
    $('intro').textContent=`${data.length} lokasi diamati, rata-rata skor ${avg(data)} dari 5.`;
    [['Ramp layak',d=>d.r==='Ada & Layak'],['Guiding block',d=>d.g],['Parkir khusus',d=>d.p],['Toilet aksesibel',d=>d.t]].forEach(([l,f])=>{
      const n=data.filter(f).length;
      $('bars').innerHTML+=`<div class="bar"><span>${l}</span><div class="track"><div class="fill" style="width:${n/data.length*100}%"></div></div><span>${n} dari ${data.length}</span></div>`;
    });
  },
  direktori(data){
    for(const [id,key] of [['kat','k'],['kec','c']])
      [...new Set(data.map(d=>d[key]))].sort().forEach(v=>$(id).add(new Option(v,v)));
    let map,layer;
    if(window.L){
      map=L.map('map').setView([-2.985,120.19],12);
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png',{attribution:'&copy; OpenStreetMap'}).addTo(map);
      layer=L.layerGroup().addTo(map);
    }
    const render=()=>{
      const q=$('q').value.toLowerCase(),k=$('kat').value,c=$('kec').value;
      const list=data.filter(d=>d.n.toLowerCase().includes(q)&&(!k||d.k===k)&&(!c||d.c===c));
      $('count').textContent=list.length?`${list.length} lokasi`:'Tidak ada lokasi yang cocok. Ubah filter.';
      $('rows').innerHTML=list.map(d=>`<tr><td>${link(d)}</td><td>${d.k}</td><td>${d.c}</td><td>${d.s}</td></tr>`).join('');
      if(map){layer.clearLayers();if(list.length)map.fitBounds(list.map(d=>[d.lat,d.lng]),{padding:[30,30],maxZoom:15});list.forEach(d=>L.circleMarker([d.lat,d.lng],{radius:10,color:'#fff',weight:2,fillColor:d.s>=4?'#14807a':d.s>=2?'#d99a1e':'#c8553d',fillOpacity:1}).bindPopup(`<div class="pop"><img src="${d.img}" alt="Foto ${esc(d.n)}">${link(d)}<br>Skor ${d.s} dari 5</div>`,{minWidth:220,maxWidth:220}).addTo(layer));}
    };
    ['q','kat','kec'].forEach(i=>$(i).addEventListener('input',render));
    render();
  },
  'detail-audit'(data){
    const d=data.find(x=>x.id==new URLSearchParams(location.search).get('id'));
    if(!d){$('detail').textContent='Pilih lokasi dari halaman Direktori.';return}
    $('nama').textContent=d.n;
    const rows=[['Kategori',d.k],['Kecamatan',d.c],['Skor',d.s+' dari 5'],['Ramp',d.r],['Guiding block',yn(d.g)],['Parkir khusus',yn(d.p)],['Toilet aksesibel',yn(d.t)],['Koordinat',d.lat+', '+d.lng],['Tanggal observasi',d.w]];
    $('detail').innerHTML=`<img class="foto" src="${d.img}" alt="Foto ${esc(d.n)}"><table style="min-width:0">${rows.map(r=>`<tr><th>${r[0]}</th><td>${r[1]}</td></tr>`).join('')}</table><p><a href="${d.f}" target="_blank" rel="noopener">Lihat foto akses</a></p>`;
  },
  'instrumen-audit'(){
    $('form').addEventListener('submit',e=>{
      e.preventDefault();
      const item=Object.fromEntries(new FormData(e.target));
      try{
        localStorage.setItem('audit',JSON.stringify([...saved(),item]));
        $('msg').textContent='Audit disimpan. Lihat di halaman Laporan audit.';
        e.target.reset();
      }catch{$('msg').textContent='Gagal menyimpan. Izinkan penyimpanan di browser.'}
    });
  },
  'laporan-audit'(data){
    $('intro').textContent=`Total ${data.length} lokasi, rata-rata skor ${avg(data)} dari 5.`;
    $('rekap').innerHTML=[...new Set(data.map(d=>d.k))].map(k=>{const a=data.filter(d=>d.k===k);return`<tr><td>${k}</td><td>${a.length}</td><td>${avg(a)}</td></tr>`}).join('');
    $('prio').innerHTML=data.filter(d=>d.s<2).map(d=>`<li>${link(d)} (skor ${d.s})</li>`).join('');
    $('baru').innerHTML=saved().map(d=>`<li>${esc(d.n)}, ${esc(d.c)}: skor ${esc(d.s)}, ramp ${esc(d.r)}</li>`).join('')||'<li>Belum ada. Isi lewat Instrumen audit.</li>';
  }
};

document.querySelector(`nav a[href="${document.body.dataset.page}.html"]`)?.setAttribute('aria-current','page');

fetch('data/audit.json')
  .then(r=>{if(!r.ok)throw 0;return r.json()})
  .then(data=>pages[document.body.dataset.page](data))
  .catch(()=>{document.querySelector('main').insertAdjacentHTML('afterbegin','<p><b>Data gagal dimuat.</b> Buka website lewat Live Server di VS Code, bukan klik dua kali.</p>')});
