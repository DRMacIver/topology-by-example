---
name: Countable dimension and weight of Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.countable-dimensional, result.countable-dimensional]
  - [~arg1.first-countable, ~arg1.countable, result.second-countable]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.dim
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterDowkerBouquet.dim, fun _ _ ↦ TopologyByExample.BouquetClassical.second⟩"
---
## Statement

If $X$ is [countable-dimensional](../properties/countable-dimensional.md), so is the
[Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) $B_K(X)$. If $X$ is
[countable](../properties/countable.md) and [first countable](../properties/first-countable.md),
then $B_K(X)$ is [second countable](../properties/second-countable.md).

## Proof

Let $K$ be the fan with apex $p$ and chosen foot $b$, write $P=K\setminus\{p,b\}$, and let $a$ be
the apex of the bouquet.

*Dimension.* Let $P_0$ consist of the points of $P$ on legs over endpoints of deleted intervals, and
let $P_1=P\setminus P_0$. There are countably many such endpoints and the heights on their legs are
rational, so $P_0$ is a countable metrizable space and hence [zero-dimensional](countable-completely-regular-implies-zero-dimensional.md). The heights of points
of $P_1$ are irrational, and by the coordinates of leg and height $P_1$ is homeomorphic to a
subspace of the product of the Cantor set and the irrationals. It is zero-dimensional too. The
petals are disjoint open sets carrying the topology of $P$, so $X\times P_0$ and $X\times P_1$ are
topological sums of copies of $P_0$ and $P_1$, and are zero-dimensional. If $X=\bigcup_n A_n$ with
each $A_n$ zero-dimensional, the bouquet is the union of the subspaces $\{a\}$, $X\times P_0$,
$X\times P_1$ and $A_n$.

*Weight.* A countable first countable space [has a countable base](countable-first-countable-implies-second-countable.md) $\mathcal V$. The following countable family is a base of the bouquet: the sets
$\{a\}\cup\{(x,z):d(z,p)<1/n\}$, the sets $V\cup\{(x,z):x\in V,\ d(z,b)<1/n\}$ with $V\in\mathcal
V$, and the sets $\{x\}\times W$ with $x\in X$ and $W$ in a countable base of $P$. $\blacksquare$
