import csv,numpy as np,json,collections
rows=list(csv.DictReader(open('comparison.csv')))
assert len(rows)==77
assert all(int(r['maxbucket'])<=int(r['cap']) for p in '012' for r in csv.DictReader(open(p+'size.csv')) if int(r['cap'])>0)
audit=list(csv.DictReader(open('audit.csv')))
assert len({r['index'] for r in audit})==100
a=np.load('1a.npy');names=json.load(open('../now/pool.json'))[0]
full=np.loadtxt('shadow',dtype=int)[:,1]
levels=np.load('1cov.npy')
print('all',sum(full))
for t,c in [(85,25),(90,10),(95,0),(95,10),(101,5)]:
 for seed in range(5):
  q=np.load(f'2-{seed}-{t}-{c}.npy')
  assert len(set(q))==10000 and not full[q].any() and (100*levels[q]<313*t).all()
with open('trial-95-10.csv','w') as f:
 w=csv.writer(f);w.writerow(['reserve_index','maximum_compatible_coverage','query','audit'])
 notes={int(r['index']):r['rating'] for r in audit}
 for j in np.load('2-0-95-10.npy'):
  w.writerow([j,levels[j],'exists(x, '+' & '.join('~'*(x%2)+names[x//2]+'(x)' for x in a[j])+')',notes.get(j,'')])
html="""<!doctype html><meta charset=utf-8><title>Coverage and diversity at 10k</title>
<style>body{font:16px system-ui;max-width:980px;margin:4vh auto;color:#152f41;padding:0 2%}table{width:100%;border-collapse:collapse;font-variant-numeric:tabular-nums}td,th{border-bottom:1px solid #dae3eb;text-align:right;padding:9px}p{line-height:1.45}select{padding:7px}small{color:#506674}tr.dim{color:#8498a5;background:#f5f6f8}tr.hi{background:#d4f3e8}</style>
<small>TOPOLOGY BY EXAMPLE &nbsp; / &nbsp; DECEMBER 18–23 REPLAY</small><h1>Coverage and diversity at 10,000 triples</h1>
<p>Higher thresholds let more candidates through. Each question belongs to four overlapping groups of similar near-witnesses. The cap applies separately to every group.</p>
<label>Cluster cap <select id=cap></select></label><p id=desc></p>
<div id=plot></div><div id=tbl></div>
<p>Gray rows fell short in at least one run. The two plotted rates come from different pools. Shared pairs are pairs of historically witnessed questions with a common answering profile. Shadow hits are questions from the later reserve answered by any of the 14 rounds before removing them. Neither is a calibrated probability of triviality.</p>
<p>Peak counts the largest single historical witness. Effective profiles use inverse Simpson concentration of first matches. Capacity is the smallest post-shadow fill in five seeds, stopping at 10k. See README.md for all definitions.</p>
<script>let data=DATA,sel=document.getElementById('cap');for(let s of ['-1','0','100','50','25','10','5'])sel.add(new Option(s=='-1'?'Random':s=='0'?'Uncapped':s,s));sel.value='10';
function paint(){let rows=data.filter(r=>r.cap==sel.value),ok=r=>r.clean_min==10000&&r.hist_min==10000,valid=rows.filter(ok);
document.getElementById('desc').innerText='First tested threshold filling all five runs after shadow filtering: '+valid[0].threshold+'%.';
let v='<svg viewBox="0 0 930 320"><text x="40" y="22" fill="#006959">● Shared pairs</text><text x="210" y="22" fill="#a44212">● Shadow hits</text>';
let x=i=>55+i*82,y=p=>265-210*p/Math.max(5,...valid.flatMap(r=>[+r.hist_shared_pct,r.now_all/100]));
for(let i=0;i<rows.length;i++)v+='<text text-anchor="middle" x="'+x(i)+'" y="292">'+(rows[i].threshold==101?'Off':rows[i].threshold+'%')+'</text>';
for(let [color,get] of [['#006959',r=>+r.hist_shared_pct],['#a44212',r=>r.now_all/100]]){let pts=[];rows.forEach((r,i)=>{if(ok(r)){pts.push(x(i)+','+y(get(r)));v+='<circle fill="'+color+'" cx="'+x(i)+'" cy="'+y(get(r))+'" r="4"><title>'+get(r).toFixed(2)+'%</title></circle>'}});v+='<polyline points="'+pts.join(' ')+'" stroke="'+color+'" stroke-width="3" fill="none"/>'}
document.getElementById('plot').innerHTML=v+'</svg>';document.getElementById('tbl').innerHTML='<table><tr><th>Threshold</th><th>Capacity</th><th>Peak</th><th>Effective</th><th>Shared pairs</th><th>Shadow hits</th></tr>'+rows.map(r=>'<tr class="'+(!ok(r)?'dim':r.threshold==95&&sel.value==10?'hi':'')+'"><td>'+(r.threshold==101?'Off':r.threshold+'%')+'</td><td>'+Number(r.clean_min).toLocaleString()+'</td>'+(ok(r)?'<td>'+r.hist_max+'</td><td>'+r.hist_effective+'</td><td>'+r.hist_shared_pct+'%</td><td>'+(r.now_all/100).toFixed(2)+'%</td>':'<td colspan=4>Below target</td>')+'</tr>').join('')+'</table>'}sel.onchange=paint;paint()</script>"""
open('coverage.html','w').write(html.replace('DATA',json.dumps(rows)))
