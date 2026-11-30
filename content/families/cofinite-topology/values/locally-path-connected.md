---
property: locally-path-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.CofiniteTopology.locallyPathConnectedSpace
---
Let $x \in X$ and let $N$ be a neighbourhood of $x$. Its interior $U$ is an open
set containing $x$, so it is nonempty. By the result that
[nonempty open sets are path connected](../results/open-sets-path-connected.md),
$U$ is a path connected neighbourhood of $x$ contained in $N$. $\blacksquare$
