---
name: 'Acyclicity of nonempty path connected aspherical spaces with $H_1=0$ in dimension at most one under local path connectedness and semilocal simple connectedness and countable metacompactness and a $\sigma$-locally finite network'
kind: implication
hypotheses: [dim-at-most-one, locally-path-connected, semilocally-simply-connected, countably-metacompact, sigma-locally-finite-network, aspherical, path-connected, ~empty-space-property, trivial-first-homology]
conclusion: acyclic
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
lean_proof: >-
  @TopologyByExample.LiftedGroups.acyclic X t h6 h7 h8 h9
  (@TopologyByExample.LiftedGroups.network X t h1 h4 h5
  (@TopologyByExample.LiftedGroups.path X t h2 h3))
---
## Statement

Let $X$ have [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md)
and has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
Assume also that $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md),
[nonempty](../properties/empty-space-property.md) and
[path connected](../properties/path-connected.md) with
[trivial first homology](../properties/trivial-first-homology.md),
then it is [acyclic](../properties/acyclic.md).

## Proof

Countable metacompactness and the network give
[compact point closures](countably-metacompact-network-compact-point-closures.md).

At each point choose a path connected open neighbourhood in which
loops based at that point contract in $X$. Conjugation by paths to the
centre gives the same conclusion at every basepoint in the neighbourhood.
Thus parallel paths there are homotopic relative to their endpoints in $X$.

Consequently the fundamental groups admit
[partial lifts through a free group](order-two-partial-lifts-compact-point-closures.md).
Asphericity and vanishing first homology now give
[acyclicity](partial-lifts-acyclic.md). $\blacksquare$
