---
name: Disjoint sums of countably metacompact spaces
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_sigma
concerns: {properties: [countably-metacompact]}
---
## Statement

The topological disjoint sum of any family of
[countably metacompact](../properties/countably-metacompact.md) spaces is
countably metacompact.

## Proof

Let $(X_j)_{j \in J}$ be a family of countably metacompact spaces and let
$X = \bigsqcup_{j \in J} X_j$. Given a countable open cover $\mathcal{U}$ of
$X$, its restriction $\{U \cap X_j : U \in \mathcal{U}\}$ to each summand
$X_j$ is a countable open cover of $X_j$ and therefore admits a point-finite
open refinement $\mathcal{V}_j$ in $X_j$. Because each summand $X_j$ is open in
$X$, every set in $\mathcal{V}_j$ is open in $X$, and
$\mathcal{V} = \bigcup_{j \in J} \mathcal{V}_j$ is an open cover of $X$ refining
$\mathcal{U}$. Each point $x \in X_j$ belongs only to sets from $\mathcal{V}_j$,
of which finitely many contain $x$, so $\mathcal{V}$ is point-finite.
$\blacksquare$
