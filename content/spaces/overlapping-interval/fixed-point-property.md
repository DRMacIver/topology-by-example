---
value: true
status: lean
lean: TopologyByExample.OverlappingInterval.fixedPointProperty
---
Suppose $f(0)>0$. Every neighbourhood of any point contains $0$, so
every neighbourhood of $f(x)$ contains $f(0)$. By the generating intervals,
$f(x)\ge f(0)$ for every $x$. On the positive branch, whenever $s\le t$,
every neighbourhood of $t$ contains $s$. Continuity gives the same
relation for their images, so $f(s)\le f(t)$.
The restriction to $[0,1]$ is therefore a monotone self-map.
The supremum of $\{t:t\le f(t)\}$ is fixed, since its image is both
an upper bound and a member of this set. For $f(0)<0$ use the other
branch with the order reversed. Otherwise $0$ is fixed. $\blacksquare$
