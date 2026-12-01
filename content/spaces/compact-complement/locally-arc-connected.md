---
value: true
status: lean
lean: TopologyByExample.CompactComplement.locallyArcConnectedSpace
---
Use the [basic neighbourhoods](second-countable.md)
$V=\mathbb R\setminus([-n,p]\cup[q,n])$. Suppose $x<y$ lie in $V$.
If $-n\le x<y\le n$, then $p<x<y<q$ and the usual segment joins them in $V$.

If $x<-n$, then $(-\infty,x]\subseteq V$. Start at $y$ and take the
value $x+1-1/t$ at each time $0<t\le 1$. These values increase strictly
from negative infinity to $x$, so the map is injective. It is continuous
at $0$ because every neighbourhood of $y$ contains all sufficiently negative
reals, and continuous elsewhere because the topology is coarser than the
Euclidean topology. If $y>n$, the ray $[y,\infty)$ lies in $V$. Start
at $x$ and use $y-1+1/t$ for $0<t\le 1$ to obtain an injective path ending
at $y$ by the same argument. Thus $V$ is arc connected. $\blacksquare$
