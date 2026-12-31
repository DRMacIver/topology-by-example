---
name: 'Finiteness of finitely generated fundamental groups when $H_1=0$ in dimension at most one under semilocal contractibility and $T_{1/2}$'
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, t-half, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
lean_proof: >-
  @TopologyByExample.LiftedGroups.finite X t h4 h5
  (@TopologyByExample.LiftedGroups.half X t h1 h3
  (@TopologyByExample.LiftedGroups.contract X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is a [$T_{1/2}$ space](../properties/t-half.md).
Assume also that $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and it has [trivial first homology](../properties/trivial-first-homology.md),
then all the [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

Every point [specialises to a closed point](t-half-closed-specialisations.md).
The dimension bound therefore gives
[compact point closures](finite-dimensional-compact-point-closures.md).

At each point choose an open neighbourhood whose inclusion in $X$
is nullhomotopic. Each loop there is freely nullhomotopic in $X$,
so its based class is also trivial. Hence paths with common endpoints
in this neighbourhood are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Finite generation and vanishing first homology now make every
fundamental group [trivial](partial-lifts-perfect-fundamental-group.md),
in particular finite. $\blacksquare$
