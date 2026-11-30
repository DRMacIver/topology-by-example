---
property: limit-point-compact
value: false
when: [infinite]
status: lean
lean: TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
---
We show that the infinite set $X$ has no accumulation point. The open set
$\{p\}$ meets $X$ in no point, so $p$ is not an accumulation point of $X$. For
$x \in X$, the open set $\{x, p\}$ contains $x$ and meets $X$ in $x$ alone, so
$x$ is not an accumulation point of $X$ either. $\blacksquare$
