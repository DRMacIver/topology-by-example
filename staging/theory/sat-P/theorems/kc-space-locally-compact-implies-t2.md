---
name: 'Locally compact KC spaces are Hausdorff'
kind: implication
hypotheses: [kc-space, locally-compact]
conclusion: t2
status: lean
lean: TopologyByExample.SatP.t2_of_kc_locallyCompact
---
## Statement

Every [KC](../properties/kc-space.md) [locally compact](../properties/locally-compact.md) space is [Hausdorff](../properties/t2.md).

## Proof

Let $X$ be KC and locally compact, and let $x \neq y$ in $X$. A KC space has closed points, so $X \setminus \{y\}$ is an open neighbourhood of $x$. Local compactness gives a compact neighbourhood $K$ of $x$ with $K \subseteq X \setminus \{y\}$. Since $X$ is KC, the compact set $K$ is closed. Then the interior of $K$ and the open set $X \setminus K$ are disjoint, contain $x$ and $y$ respectively, and so separate the two points. $\blacksquare$
