---
name: 'Finiteness of finitely generated fundamental groups when $H_1=0$ in dimension at most one under local path connectedness and semilocal simple connectedness and countable metacompactness and countable dimension'
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, countably-metacompact, countable-dimensional, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
lean_proof: >-
  @TopologyByExample.LiftedGroups.finite X t h6 h7
  (@TopologyByExample.LiftedGroups.layers X t h1 h4 h5
  (@TopologyByExample.LiftedGroups.path X t h2 h3))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md).
Assume also that $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and it has [trivial first homology](../properties/trivial-first-homology.md),
then all the [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

Every singleton has [compact closure](finite-dimension-layers-compact-point-closures.md)
by the two dimension bounds and countable metacompactness.

At each point choose a path connected open neighbourhood in which
loops based at that point contract in $X$. Conjugation by paths to the
centre gives the same conclusion at every basepoint in the neighbourhood.
Thus parallel paths there are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Finite generation and vanishing first homology now make every
fundamental group [trivial](partial-lifts-perfect-fundamental-group.md),
in particular finite. $\blacksquare$
