---
name: 'Finite generation of homology for path connected aspherical spaces with finitely generated $\pi_1$ in dimension at most one under semilocal contractibility and countable metacompactness and a $\sigma$-locally finite network'
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, countably-metacompact, sigma-locally-finite-network, aspherical, path-connected, finitely-generated-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.LiftedGroups.fg
lean_proof: >-
  @TopologyByExample.LiftedGroups.fg X t h5 h6 h7
  (@TopologyByExample.LiftedGroups.network X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.contract X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Assume also that $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [aspherical](../properties/aspherical.md) and
[path connected](../properties/path-connected.md) with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
it has [finitely generated homology](../properties/finitely-generated-homology.md).

## Proof

Countable metacompactness and the network give
[compact point closures](countably-metacompact-network-compact-point-closures.md).

At each point choose an open neighbourhood whose inclusion in $X$
is nullhomotopic. Each loop there is freely nullhomotopic in $X$,
so its based class is also trivial. Hence paths with common endpoints
in this neighbourhood are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
The [finite generation theorem](partial-lifts-total-homology.md)
for aspherical spaces with these lifts now applies. $\blacksquare$
