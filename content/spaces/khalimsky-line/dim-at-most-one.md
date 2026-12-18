---
value: true
status: lean
lean: TopologyByExample.KhalimskyLine.dimAtMostOne
---
Given a finite open cover $(V_i)$, choose for each even integer $n$
an index $i$ with $n\in V_i$. Assign the smallest neighbourhood
$\{n-1,n,n+1\}$ to that index. Replace $V_i$ by the union of all
neighbourhoods assigned to it. These open sets still cover the line
and are contained in the original sets. An even integer belongs to
one neighbourhood and an odd integer to two, so the shrinking has
multiplicity at most two. $\blacksquare$
