---
name: Regular locally Euclidean spaces are strongly locally homogeneous
kind: implication
hypotheses: [regular, locally-euclidean]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.LocalModels.slh
---
## Statement

Every [regular](../properties/regular.md)
[locally Euclidean](../properties/locally-euclidean.md) space is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Each chart domain is homeomorphic to an open subset of a
[Euclidean space](euclidean-strong-local-homogeneity.md).
Strong local homogeneity passes to [open subspaces](open-subspace-strongly-locally-homogeneous.md),
so holds in every chart domain. The [open cover criterion](strongly-locally-homogeneous-from-open-cover.md)
now applies. $\blacksquare$
