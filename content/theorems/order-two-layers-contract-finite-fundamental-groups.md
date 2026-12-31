---
name: 'Finiteness of finitely generated fundamental groups when $H_1=0$ in dimension at most one under semilocal contractibility and countable metacompactness and countable dimension'
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, countably-metacompact, countable-dimensional, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
lean_proof: >-
  @TopologyByExample.LiftedGroups.finite X t h5 h6
  (@TopologyByExample.LiftedGroups.layers X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.contract X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md).
Assume also that $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and it has [trivial first homology](../properties/trivial-first-homology.md),
then all the [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

Every singleton has [compact closure](finite-dimension-layers-compact-point-closures.md)
by the two dimension bounds and countable metacompactness.

At each point choose an open neighbourhood whose inclusion in $X$
is nullhomotopic. Each loop there is freely nullhomotopic in $X$,
so its based class is also trivial. Hence paths with common endpoints
in this neighbourhood are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Finite generation and vanishing first homology now make every
fundamental group [trivial](partial-lifts-perfect-fundamental-group.md),
in particular finite. $\blacksquare$
