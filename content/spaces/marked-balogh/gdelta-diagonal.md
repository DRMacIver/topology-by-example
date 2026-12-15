---
value: true
status: lean
lean: TopologyByExample.MarkedBalogh.gdelta
---
For $l\in I$ and $v\in\mathbb N$ put
$$
U_{l,v}=\{(a,n):m(a,l)>0,\ m(a,l)+n=v\}.
$$
If $(a,n+1)\in U_{l,v}$, write $m(a,l)=j+1$.
Then $R(l,j+1)=d(R(l,j))\in\mathcal F_a$, so the points $(b,n)$
with $b$ in this filter member belong to $U_{l,v}$. Thus $U_{l,v}$
is open. The sets cover the space since $m(a,a)=1$.

Each $U_{l,v}$ meets each fibre of the
[projection to Cantor space](results/projection.md) in at most one point.
Hence the diagonal is the intersection of the open set
$\bigcup_{l,v} U_{l,v}\times U_{l,v}$ with the set of pairs having
equal projections. The latter is $G_\delta$ by continuity and
metrizability of Cantor space. $\blacksquare$
