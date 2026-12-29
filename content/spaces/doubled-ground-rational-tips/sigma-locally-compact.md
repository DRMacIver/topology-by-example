---
value: true
status: lean
lean: TopologyByExample.RationalTips.sigmaLocallyCompact
---
If $K\subseteq\mathbb R$ is compact, restrict an open cover of $p^{-1}(K)$
to the ground copy $x\mapsto g_{x,0}$. A finite number of the resulting
open sets cover $K$. The same members of the original cover then cover
all of $p^{-1}(K)$, since each open set containing $g_{x,0}$ contains
the whole fibre over $x$. Thus $p^{-1}(K)$ is compact.

Apply this to $K=[-n,n]$ for $n\in\mathbb N$. These inverse images
cover the space, and every point belongs to the open set $p^{-1}((-n,n))$
for some $n$. Hence every point has a compact neighbourhood. $\blacksquare$
