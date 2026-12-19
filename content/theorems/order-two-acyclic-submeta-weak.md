---
name: Acyclicity in submetacompact spaces of dimension at most one under simply connected neighbourhoods
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, submetacompact, aspherical, path-connected, ~empty-space-property, trivial-first-homology]
conclusion: acyclic
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
lean_proof: "@TopologyByExample.LiftedGroups.acyclic X t h4 h5 h6 h7 (@TopologyByExample.LiftedGroups.of_submeta X t h1 h3 (@TopologyByExample.LiftedGroups.weak X t h2))"
---
## Statement

Let $X$ be a [submetacompact](../properties/submetacompact.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md),
[path connected](../properties/path-connected.md) and
[nonempty](../properties/empty-space-property.md) with
[trivial first homology](../properties/trivial-first-homology.md),
then $X$ is [acyclic](../properties/acyclic.md).

## Proof

Submetacompactness gives
[compact point closures](t0-submetacompact-nonempty-implies-has-closed-point.md).
It passes to closed subspaces, so each closed countably compact
subset is [compact](countably-compact-submetacompact-implies-compact.md).

Inside a simply connected neighbourhood take a smaller open
neighbourhood. Any loop there contracts in the larger neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Asphericity and vanishing first homology now give
[acyclicity](partial-lifts-acyclic.md). $\blacksquare$
