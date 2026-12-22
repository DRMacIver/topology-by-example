---
name: Vaughan's space is a closed subspace
status: lean
lean: TopologyByExample.ConvexVaughanExtension.closed_copy
order: 10
---
## Statement

The map $x\mapsto\delta_x$ is a homeomorphism of $V$ onto a closed subspace of $E$.

## Proof

For each $A\in\mathcal B$ the function $x\mapsto\delta_x(A)$ is the characteristic function of an open and closed set, so it is continuous. Hence the map is continuous. It is injective: for $x\ne y$ there is $A\in\mathcal B$ with $x\in A$ and $y\notin A$, because $V$ is [zero-dimensional](../../vaughan-space/zero-dimensional.md) and $T_1$.

We show that the map is closed. Let $F\subseteq V$ be closed. Then $F$ is countably compact, and so is its image. The space $E$ is Hausdorff and [first countable](../first-countable.md), so its countably compact subsets are closed: a point in the closure of such a set is the limit of a sequence in the set, and this sequence has a cluster point in the set, which can only be its limit. $\blacksquare$
