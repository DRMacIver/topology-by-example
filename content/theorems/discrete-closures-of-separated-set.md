---
name: Discrete families of singleton closures from open covers
kind: general
concerns: {properties: [strongly-star-compact, strongly-star-lindelof, collectionwise-normal]}
status: lean
lean: TopologyByExample.StarCover.discrete_closures_of_separated
---
## Statement

Let $\mathcal U$ be an open cover of $X$ and let $D\subseteq X$ meet
each member of $\mathcal U$ in at most one point. Then
$(\overline{\{d\}})_{d\in D}$ is a
[discrete family](../properties/collectionwise-normal.md).

## Proof

For each $x\in X$ choose $U\in\mathcal U$ containing $x$. If $U$ meets
$\overline{\{d\}}$, then $d\in U$ since $U$ is open. Thus $U$ meets at
most one of the singleton closures. $\blacksquare$
