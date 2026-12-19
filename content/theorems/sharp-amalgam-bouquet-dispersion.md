---
name: Dispersion sets and category of sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [result.baire]
  - [~result.lindelof]
status: lean
lean: TopologyByExample.LiphamAmalgam.biconnectedSpace
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.LiphamAmalgam.biconnectedSpace X,
  fun _ ↦ TopologyByExample.LiphamAmalgam.hasCountableDispersionSet X,
  TopologyByExample.LiphamAmalgam.not_hasDispersionPoint X,
  TopologyByExample.LiphamAmalgam.baireSpace X,
  TopologyByExample.LiphamAmalgam.not_lindelofSpace X⟩
---
## Statement

For nonempty $X$ the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) is a
[Baire space](../properties/baire.md) without a [dispersion point](../properties/has-dispersion-point.md),
fails to be Lindelöf and, when $X$ is totally disconnected, is
[biconnected](../properties/biconnected.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Write $Y$ for the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md).
The projection $\pi$ sending $i_x(y)$ to $y$ is continuous and onto, and each $i_x$ is an
embedding. A Lindelöf bouquet would give a Lindelöf image $Y$, impossible since $Y$ is
[nonseparable](../spaces/cantor-tree-metric-amalgam/separable.md) and
[Lindelöf metrizable spaces are separable](lindelof-metrizable-implies-separable.md).

The open sets $i_x(Y\setminus P)$ have dense union. Indeed, each point lies in some copy,
and no nonempty open subset of $Y$ lies in $P$, since $P$ is discrete and $Y$ is connected,
Hausdorff and nondegenerate. Each of these open sets is Baire, being homeomorphic to an
open subset of the [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md)
space $Y$. Their disjoint union is Baire, since any countable family of dense open sets
restricts to such a family on each open summand. Thus the
[bouquet is Baire](baire-dense-open-subspace.md).

The copies are connected and all contain $K$, so the bouquet is connected.
Even after one point is removed, a fixed copy still contains a nondegenerate connected
set, since [deleting finitely many points leaves $Y$ connected](../spaces/cantor-tree-metric-amalgam/has-dispersion-point.md).

If $X$ is totally disconnected, so is every fibre of $\pi$. The fibre at $p$ is $X$,
those at points of $K$ are singletons and all the others are discrete. Hence every
nondegenerate connected subset has nondegenerate connected image. Two such images
[meet in $K$](../spaces/cantor-tree-metric-amalgam/biconnected.md), so the original sets
also meet in $K$. This proves biconnectedness, and applying the assertion to a set twice
shows that the countable set $K$ disperses the bouquet. $\blacksquare$
