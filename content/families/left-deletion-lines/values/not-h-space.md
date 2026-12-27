---
property: h-space
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_h_space
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_h_space I'
---
All paths are constant by [punctiformity](punctiform.md), so
a multiplication $m$ with homotopy unit $e$ would satisfy
$m(x,e)=m(e,x)=x$.

Take a [neighbourhood $W$ of $e$](../results/barriers.md) missing
points arbitrarily near $e$ from the left. By continuity and the
[right intervals in neighbourhoods](../results/neighbourhoods.md),
there is a neighbourhood $U$ of $e$ and a $b>e$ such that
$m(U\times[e,b])\subseteq W$. Since $m(e,b)=b>e$, a neighbourhood
of $e$ inside $U$ satisfies $m(x,b)>e$ throughout. Choose $x<e$
in that neighbourhood. The [connected interval](../results/intervals.md)
$[e,b]$ maps by $m(x,\cdot)$ to a connected set containing $x$
and $m(x,b)$. As the ordinary coordinate is continuous, the image
contains $[x,e]$, contradicting the choice of $W$. $\blacksquare$
