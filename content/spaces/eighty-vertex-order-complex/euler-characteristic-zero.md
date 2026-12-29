---
value: true
status: lean
lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.euler
---
Count chains by their largest member. If $c_k(v)$ counts chains with
$k$ vertices ending at $v$, then $c_1(v)=1$ and
$c_{k+1}(v)=\sum_{u<v}c_k(u)$. Summing over $v$ gives
$80,620,1080,540$ for $k=1,2,3,4$, respectively. No chain has five
vertices. Thus $\chi(M)=80-620+1080-540=0$. $\blacksquare$
