---
name: Locally relatively compact T₀ spaces with σ-locally finite networks are D-spaces
kind: implication
hypotheses: [t0, locally-relatively-compact, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_network_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[T₀](../properties/t0.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Intersecting the members of the network with $Z$, the subspace of closed
points, gives a network there. Each locally finite layer remains locally
finite in $Z$. The space $Z$ is T₁, so it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).

In a locally relatively compact T₀ space every point
[has a closed specialisation](t0-locally-relatively-compact-menger-implies-van-douwen-d-space.md).
Thus a closed discrete kernel in $Z$ for the restricted neighbourhood
assignment [remains closed discrete and covers the whole space by its
assigned sets](menger-closed-specializations.md). $\blacksquare$
