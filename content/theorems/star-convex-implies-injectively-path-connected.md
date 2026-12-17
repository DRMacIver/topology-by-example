---
name: Star-convex sets are injectively path connected
kind: general
concerns: {properties: [injectively-path-connected, t2]}
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_of_starConvex
---
## Statement

Every star-convex subset $S$ of a Hausdorff real topological vector space $E$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

If $S$ is empty, it is vacuously injectively path connected. Otherwise, let $o \in E$ be a star centre for $S$, meaning that $(1 - t)o + t x \in S$ for all $x \in S$ and $t \in I$; picking any $x \in S$ and setting $t = 0$ shows $o \in S$.

For any $x \in S$ with $x \ne o$, the straight-line parametrisation $t \mapsto (1 - t)o + t x$ is a continuous injection from $I$ into $S$ joining $o$ to $x$. Consequently, any two distinct points $x, y \in S$ are each either equal to $o$ or joined to $o$ by an arc in $S$. Since $S$ is Hausdorff, [joining arcs in Hausdorff spaces](joining-arcs-in-hausdorff-spaces.md) yields an arc in $S$ from $x$ to $y$. $\blacksquare$
