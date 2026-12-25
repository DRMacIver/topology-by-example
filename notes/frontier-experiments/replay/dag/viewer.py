import csv,json
def read(f):return list(csv.DictReader(open(f+'.csv')))
rows=[]
for p,pop in [('1','clean'),('1','all'),('0','all')]:
 for s,r in zip(read(p+'satwidth'),read(p+'opwidth')):
  if s['scope']!=pop:continue
  assert s['triples']==r['triples']
  rows.append(dict(pool=p+pop,**r,sat=s['width']))
with open('widths.csv','w') as f:
 w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
page="""<!doctype html><meta charset=utf-8><title>Width of the topology question DAG</title>
<style>body{max-width:960px;margin:32px auto;font:16px system-ui;color:#193044;padding:0 3%}h1{letter-spacing:-1px}h2{margin-top:36px}select{padding:8px;background:white;color:inherit}table{width:100%;border-collapse:collapse;font-variant-numeric:tabular-nums}td,th{border-bottom:1px solid #d2dfe4;text-align:right;padding:7px}th:first-child,td:first-child{text-align:left}.ok{color:#056958;font-weight:650}small{color:#506273}p{line-height:1.5}#view{overflow-x:auto}</style>
<small>TOPOLOGY BY EXAMPLE / DECEMBER 2026</small><h1>How many questions can be incomparable?</h1>
<select id=pool><option value=1clean>Dec 23 · shadow answers removed</option><option value=1all>Dec 23 · before shadow filter</option><option value=0all>Dec 18 · historical frontier</option></select>
<p>Each bar is the width with operator transfers. The gray tip shows the additional width if only same-space implications are used. The vertical line marks 10,000. A higher threshold admits more questions.</p><div id=chart></div>
<h2>Historical replay at 10,000</h2><select id=threshold></select><div id=view></div>
<p>Five shuffles per setting. Peak is the largest number answered by one Dec 23 profile. Shared pairs are the percentage of witnessed pairs with a common answering profile. Pairs linked in either direction count once. Rows that fell short in any run only show the minimum size.</p>
<p>Width is exact within the recorded reachability relation. Binary sections use twelve fixed operands and self-pairing. More transfer rules may reduce these widths. Historical survival alone cannot establish difficulty.</p>
<script>
const widths=WIDTHS,replay=REPLAY,names={random:'Random',gap:'Near witnesses',g10:'Near + cap 10',scc:'One per SCC',sat:'Same-space antichain',sink:'Sink antichain',sinkCone:'Sink + cones',sinkCap:'Sink + cones + cap',source:'Source antichain',sourceCone:'Source + cones',sourceCap:'Source + cones + cap'};
let [pool,chart,threshold,view]=['pool','chart','threshold','view'].map(id=>document.getElementById(id));
for(let n of [87,90,93,95,98,101])threshold.add(new Option(n==101?'No filter':n+'%',n));threshold.value=95;
function paint(){
let a=widths.filter(r=>r.pool==pool.value),scale=610/Math.max(...a.map(r=>+r.sat)),s='';
a.forEach((r,i)=>{let y=i*28;s+='<text x="5" y="'+(y+17)+'">'+(r.threshold==101?'Off':r.threshold+'%')+'</text><rect x="60" y="'+y+'" height="20" width="'+scale*r.sat+'" fill="#b5c7d3"/><rect x="60" y="'+y+'" height="20" width="'+scale*r.width+'" fill="'+(r.width>=10000?'#037869':'#657a90')+'"><title>'+r.triples+' triples · '+r.scc+' components · SAT width '+r.sat+'</title></rect><text x="'+(70+scale*r.sat)+'" y="'+(y+16)+'">'+Number(r.width).toLocaleString()+'</text>'});
chart.innerHTML='<svg viewBox="0 0 770 425">'+s+'<path d="M'+(60+10000*scale)+' 0v417" stroke="#bd5525" stroke-width="2"/></svg>';
view.innerHTML='<table><tr><th>Selection</th><th>Min size</th><th>Linked pairs</th><th>Witnessed</th><th>Peak</th><th>Shared pairs</th><th>Effective</th></tr>'+replay.filter(r=>r.threshold==threshold.value).map(r=>'<tr><td>'+names[r.method]+'</td><td>'+r.min_n+'</td>'+(r.min_n<10000?'<td colspan=5>Shortfall</td>':'<td class="'+(r.comparable==0?'ok':'')+'">'+Number(r.comparable).toLocaleString()+'</td><td>'+r.hits+'</td><td>'+r.peak+'</td><td>'+r.pair_pct+'%</td><td>'+Number(r.effective).toFixed(1)+'</td>')+'</tr>').join('')+'</table>'}
pool.onchange=threshold.onchange=paint;paint()</script>"""
open('report.html','w').write(page.replace('WIDTHS',json.dumps(rows)).replace('REPLAY',json.dumps(read('0summary'))))
