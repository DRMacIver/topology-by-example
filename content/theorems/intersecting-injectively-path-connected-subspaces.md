---
name: The union of two intersecting injectively path connected subspaces of a Hausdorff space is injectively path connected
kind: general
concerns: {properties: [injectively-path-connected, t2]}
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_union
---
## Statement

If two [injectively path connected](../properties/injectively-path-connected.md) subspaces of a
[Hausdorff space](../properties/t2.md) intersect, their union is injectively path connected.

## Proof

Let $A$ and $B$ be the two injectively path connected subspaces, and choose a point
$p \in A \cap B$. Given distinct points $x, y \in A \cup B$, if $x = p$ then
$y$ belongs to either $A$ or $B$, which contains $p$ and is injectively path connected, so
an arc in $A \cup B$ joins $x$ to $y$; similarly if $y = p$. Otherwise both
$x$ and $y$ differ from $p$, so each is joined to $p$ by an arc in $A$ or $B$,
and hence in $A \cup B$. Since $A \cup B$ is Hausdorff as a subspace,
[joining these arcs](joining-arcs-in-hausdorff-spaces.md) yields an arc in
$A \cup B$ from $x$ to $y$. $\blacksquare$
