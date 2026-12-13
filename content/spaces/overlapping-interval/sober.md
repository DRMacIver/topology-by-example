---
value: true
status: lean
lean: TopologyByExample.OverlappingInterval.sober
---
Let $S$ be an irreducible closed subset. It is closed in the ordinary
compact interval as well, so choose $p\in S$ minimizing $|p|$.
If $p=0$, every nonempty open set contains $p$.

Otherwise $S$ lies entirely on one side of zero. Indeed, if it met
both sides, then $[-1,|p|)$ and $(-|p|,1]$ would each meet $S$, while
their intersection would miss $S$, contradicting irreducibility.
For any $q\in S$, the point $p$ now lies between $0$ and $q$, so every
open set containing $q$ contains $p$ as well.

In either case $S=\overline{\{p\}}$ since $S$ is closed. The generic
point is unique by the T₀ property. $\blacksquare$
