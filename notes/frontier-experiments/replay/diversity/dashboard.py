import csv,json
rows=list(csv.DictReader(open('means.csv')))
assert len(rows)==874
page="""<!doctype html><meta charset=utf-8><title>Diversity replay</title>
<style>body{max-width:1000px;margin:4vh auto;font:16px system-ui;color:#183449;padding:0 2%}select{padding:8px;margin:6px;background:white}table{width:100%;border-collapse:collapse;font-variant-numeric:tabular-nums}td,th{text-align:right;border-bottom:1px solid #dae4e7;padding:7px}td:first-child,th:first-child{text-align:left}p{line-height:1.5}small{color:#46647b}</style>
<small>TOPOLOGY BY EXAMPLE &nbsp; / &nbsp; HISTORICAL REPLAY</small><h1>How often does one space answer several questions?</h1>
<label>December <select id=w></select></label><label>Sample <select id=n></select></label><br>
<label>Chart <select id=m></select></label><div id=c></div><div id=t></div>
<p>Five-shuffle means. The peak counts every match by a single later profile. Shared pairs are percentages among witnessed questions. Effective profiles use first-match assignment. Lower overlap is preferable. More effective profiles indicate less concentration.</p>
<p>Gap uses two-sign witnesses without an explicit contradiction when available. Near includes all two-sign witnesses. Logic uses unit propagation. See README.md for weights, caps and limitations. These are historical triples before individual query screening.</p>
<script>const rows=DATA,windows={'7L':'18–23 · 80% filter','1L':'18–23','0L':'15–23',0:'15–18',1:'18–19',2:'19–20',3:'20–21',4:'21–22',5:'22–23'},metrics={max:'Peak',pair_pct:'Shared pairs %',effective:'Effective profiles',hits:'Witnessed',sat:'Refuted',distinct:'Distinct first profiles'},colors={random:'#a73333',balanced:'#8658ad',gap:'#00866c',plus:'#1159b5',caps:'#be7010'};
const [W,N,M,C,T]=['w','n','m','c','t'].map(id=>document.getElementById(id));
for(let k in windows)W.add(new Option(windows[k],k));W.value='7L';
for(let i of [10000,7500,5000,2500,1000,500,100,-500])N.add(new Option(i<0?'500 witnessed':i,i));
for(let k in metrics)M.add(new Option(metrics[k],k));
function show(){let a=rows.filter(r=>r.window==W.value),key=M.value;if(N.value<0&&!W.value.endsWith('L'))N.value=10000;
let b=a.filter(r=>r.size==N.value).sort((x,y)=>x[key]-y[key]),u=a.filter(r=>r.size>0&&colors[r.method]),h=Math.max(1,...u.map(r=>+r[key])),s='';
for(let k in colors){let v=u.filter(r=>r.method==k);if(!v.length)continue;s+='<polyline fill="none" stroke-width="3" stroke="'+colors[k]+'" points="'+v.map(r=>(60+r.size*.08)+','+(236-210*r[key]/h)).join(' ')+'"/>'}
C.innerHTML='<svg viewBox="0 0 920 275" width="100%"><path d="M60 26V236H860" stroke="#809aaa" fill="none"/><text x="0" y="32">'+h.toFixed(1)+'</text><text x="44" y="256">0</text><text x="435" y="256">5,000</text><text x="820" y="256">10,000</text>'+s+'</svg>';
T.innerHTML='<table><tr><th>Method</th>'+Object.values(metrics).map(x=>'<th>'+x+'</th>').join('')+'</tr>'+b.map(r=>'<tr><td style="color:'+(colors[r.method]||'#183449')+'">'+r.method+'</td>'+Object.keys(metrics).map(k=>'<td>'+Number(r[k]).toFixed(k=='pair_pct'?2:1)+'</td>').join('')+'</tr>').join('')+'</table>'}
W.onchange=N.onchange=M.onchange=show;show()</script>"""
open('replay.html','w').write(page.replace('DATA',json.dumps(rows)))
