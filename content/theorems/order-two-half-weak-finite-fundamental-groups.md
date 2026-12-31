---
name: 'Finiteness of finitely generated fundamental groups when $H_1=0$ in dimension at most one under simply connected neighbourhoods and $T_{1/2}$'
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, t-half, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
lean_proof: >-
  @TopologyByExample.LiftedGroups.finite X t h4 h5
  (@TopologyByExample.LiftedGroups.half X t h1 h3
  (@TopologyByExample.LiftedGroups.weak X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is a [$T_{1/2}$ space](../properties/t-half.md).
Assume also that $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and it has [trivial first homology](../properties/trivial-first-homology.md),
then all the [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

Every point [specialises to a closed point](t-half-closed-specialisations.md).
The dimension bound therefore gives
[compact point closures](finite-dimensional-compact-point-closures.md).

Inside a simply connected neighbourhood choose an open neighbourhood.
Two paths there with the same endpoints are homotopic relative to their
endpoints in the larger neighbourhood, hence in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Finite generation and vanishing first homology now make every
fundamental group [trivial](partial-lifts-perfect-fundamental-group.md),
in particular finite. $\blacksquare$
