---
name: 'Torsion-free homology for aspherical spaces in dimension at most one under simply connected neighbourhoods and countable metacompactness and a countable dispersion set'
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, countably-metacompact, has-countable-dispersion-set, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree
lean_proof: >-
  @TopologyByExample.LiftedGroups.torsionFree X t h5
  (@TopologyByExample.LiftedGroups.dispersion X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.weak X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Assume also that $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md), it has
[torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The dispersion set and countable metacompactness in finite dimension
give [compact point closures](finite-dimension-dispersion-compact-point-closures.md).

Inside a simply connected neighbourhood choose an open neighbourhood.
Two paths there with the same endpoints are homotopic relative to their
endpoints in the larger neighbourhood, hence in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
For aspherical spaces these lifts imply
[torsion-free integral homology](partial-lifts-torsion-free-homology.md). $\blacksquare$
