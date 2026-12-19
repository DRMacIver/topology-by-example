---
name: Acyclicity in countably metacompact meta-Lindelöf spaces of dimension at most one under simply connected neighbourhoods
kind: implication
hypotheses: [dim-at-most-one, weakly-locally-simply-connected, countably-metacompact, meta-lindelof, aspherical, path-connected, ~empty-space-property, trivial-first-homology]
conclusion: acyclic
status: lean
lean: TopologyByExample.LiftedGroups.acyclic
lean_proof: "@TopologyByExample.LiftedGroups.acyclic X t h5 h6 h7 h8 (@TopologyByExample.LiftedGroups.of_meta X t h1 h3 h4 (@TopologyByExample.LiftedGroups.weak X t h2))"
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space
of [dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [aspherical](../properties/aspherical.md),
[path connected](../properties/path-connected.md) and
[nonempty](../properties/empty-space-property.md) with
[trivial first homology](../properties/trivial-first-homology.md),
then $X$ is [acyclic](../properties/acyclic.md).

## Proof

Point closures are countably compact by countable metacompactness.
Every closed countably compact subset inherits meta-Lindelöfness
and is [compact](countably-compact-meta-lindelof-implies-compact.md).
In particular the point closures are compact.

Inside a simply connected neighbourhood take a smaller open
neighbourhood. Any loop there contracts in the larger neighbourhood.
Hence two paths in this open neighbourhood with the same endpoints
are homotopic relative to their endpoints in $X$.

The fundamental groups therefore admit
[partial lifts through a free group](order-two-partial-lifts.md).
Asphericity and vanishing first homology now give
[acyclicity](partial-lifts-acyclic.md). $\blacksquare$
