---
property: developable
when: [developable-fibre]
value: true
status: lean
lean: TopologyByExample.SplitSequences.Data.developable
lean_proof: 'TopologyByExample.SplitSequences.Data.developable M'
---
Fix a development $(\mathcal U_i)$ of $F$. At stage $k$ take
all tails $R(x,k),L(d,k)$ and, in the cell $F_{x,n}$, the copy of
$\mathcal U_{\max(0,k-n-1)}$. Each special point belongs just to its
own tail. A point of $F_{x,n}$ has, at stage $k=i+n+1$, exactly
the star it has in $\mathcal U_i$ inside that cell.
This gives neighbourhood bases at all points. $\blacksquare$
