---
name: 'Torsion-free homology for aspherical spaces in dimension at most one under simply connected neighbourhoods and countable metacompactness and countable dimension'
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, countably-metacompact, countable-dimensional, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree X t h5
  (@TopologyByExample.LiftedGroups.layers X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.weak X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md).
Assume also that $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md), it has
[torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Every singleton has [compact closure](finite-dimension-layers-compact-point-closures.md)
by the two dimension bounds and countable metacompactness.

Inside a simply connected neighbourhood choose an open neighbourhood.
Two paths there with the same endpoints are homotopic relative to their
endpoints in the larger neighbourhood, hence in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
For aspherical spaces these lifts imply
[torsion-free integral homology](partial-lifts-torsion-free-homology.md). $\blacksquare$
