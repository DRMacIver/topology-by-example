---
value: true
status: lean
lean: TopologyByExample.WheelDetachedSpokes.preconnectedSpace
---
We use that $W$ is connected if, whenever it is covered by two closed subsets $F, G$ of the plane
with $W \cap F \cap G = \emptyset$, it lies in one of them. Let $F$ and $G$ be such sets, and say
$o \in F$ (otherwise exchange the roles of $F$ and $G$). Then $o \notin G$, and since $G$ is closed,
some disc $D$ of radius $\delta > 0$ about $o$ misses $G$.

Each spoke is connected, being the image of an interval, so it lies in $F$ or in $G$. Choose $M$
with $2^{-M} < \delta$. For $m \ge M$ the point $2^{-(m + 1)} u_m$ of $A_m$ lies in $D$, so not in
$G$, and hence $A_m \subseteq F$.

Suppose that some spoke $A_n$ lies in $G$. By the argument in the proof that
[each spoke is nowhere dense](results/spoke-nowhere-dense.md), for every $\varepsilon > 0$ there is
$m \ge M$ with $u_m$ within $\varepsilon$ of $u_n$. These points $u_m$ lie in $A_m \subseteq F$, and
$F$ is closed, so $u_n \in F$. But $u_n \in A_n \subseteq G$, so $u_n \in W \cap F \cap G$, a
contradiction. Hence every spoke lies in $F$, and $W \subseteq F$. $\blacksquare$
