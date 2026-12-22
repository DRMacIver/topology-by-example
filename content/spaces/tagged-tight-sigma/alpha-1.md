---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.alpha
---
## Proof

Let $(S_n)_{n\in\mathbb N}$ be countably infinite sets converging to
$p$, and put $S=\bigcup_n S_n$. Take the union $J$ of the supports of
the points of $S\cap K$ and of the one or two points of $K$ required
in every neighbourhood of $p$, including $p$ itself if $p\in K$.
This is a countable set of coordinates.

There is a countable neighbourhood base at $p$ in $S\cup\{p\}$.
For each required point of $K$, take a basic neighbourhood using
rational intervals on finitely many coordinates of $J$. Take their
union, adjoin $p$ and the tags forced by $p$, and restrict to
$S\cup\{p\}$. These choices suffice since all relevant functions
vanish outside $J$.

Take a decreasing such base $(V_n)$ by forming successive finite
intersections. The set $\bigcup_n(S_n\cap V_n)$ omits only finitely
many points of each $S_n$. Outside $V_m$ it has points only from
the finitely many sets $S_n$ with $n<m$, each contributing finitely
many. Thus it is countably infinite and converges to $p$. $\blacksquare$
