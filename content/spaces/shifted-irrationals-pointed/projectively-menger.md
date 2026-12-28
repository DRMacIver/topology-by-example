---
value: false
status: lean
lean: TopologyByExample.ShiftedIrrationals.not_projectivelyMenger
---
The map $x\mapsto\sqrt 2+x$ is continuous from $X$ onto the ordinary
irrationals. They are
[homeomorphic to Baire space](../baire-space/results/irrationals.md),
a separable metrizable space.

For each $n\in\mathbb N$ cover Baire space $\mathbb N^{\mathbb N}$
by the open sets $\{f:f(n)\le k\}$ for $k\in\mathbb N$.
Given finitely many selections from each cover, take $f(n)$ larger
than all selected bounds in cover $n$. Then $f$ is missed by the
selections, so this image is not Menger. $\blacksquare$
