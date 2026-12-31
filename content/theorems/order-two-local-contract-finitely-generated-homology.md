---
name: 'Finite generation of homology for path connected aspherical spaces with finitely generated $\pi_1$ in dimension at most one under semilocal contractibility and local relative compactness'
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, locally-relatively-compact, aspherical, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.LiftedGroups.fg
lean_proof: >-
  @TopologyByExample.LiftedGroups.fg X t h4 h5 h6
  (@TopologyByExample.LiftedGroups.compact_neighbourhood_closures X t h1 h3
  (@TopologyByExample.LiftedGroups.contract X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).
Assume also that $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [aspherical](../properties/aspherical.md) and
[path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

The closure of each singleton is a closed subset of a compact
neighbourhood closure and hence is compact.

At each point choose an open neighbourhood whose inclusion in $X$
is nullhomotopic. Each loop there is freely nullhomotopic in $X$,
so its based class is also trivial. Hence paths with common endpoints
in this neighbourhood are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
The [finite generation theorem](partial-lifts-total-homology.md)
for aspherical spaces with these lifts now applies. $\blacksquare$
