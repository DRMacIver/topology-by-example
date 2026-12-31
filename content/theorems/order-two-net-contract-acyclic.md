---
name: 'Acyclicity of nonempty path connected aspherical spaces with $H_1=0$ in dimension at most one under semilocal contractibility and countable metacompactness and a $\sigma$-locally finite network'
kind: implication
hypotheses: [dim-at-most-one, semilocally-contractible, countably-metacompact, sigma-locally-finite-network, aspherical, path-connected, ~empty-space-property, trivial-first-homology]
conclusion: acyclic
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
lean_proof: >-
  @TopologyByExample.LiftedGroups.acyclic X t h5 h6 h7 h8
  (@TopologyByExample.LiftedGroups.network X t h1 h3 h4
  (@TopologyByExample.LiftedGroups.contract X t h2))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Assume also that $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [aspherical](../properties/aspherical.md),
[nonempty](../properties/empty-space-property.md) and
[path connected](../properties/path-connected.md) with
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

Countable metacompactness and the network give
[compact point closures](countably-metacompact-network-compact-point-closures.md).

At each point choose an open neighbourhood whose inclusion in $X$
is nullhomotopic. Each loop there is freely nullhomotopic in $X$,
so its based class is also trivial. Hence paths with common endpoints
in this neighbourhood are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Asphericity and vanishing first homology now give
[acyclicity](partial-lifts-acyclic.md). $\blacksquare$
