---
name: Hausdorff space with infinitely many open orbits and non-compact-open homeomorphism group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace.Point
  module: TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
forms:
  subject: the Hausdorff space with infinitely many open orbits and non-compact-open homeomorphism group
---
## Definition

The disjoint union of the countable box power of $\mathbb{R}$ with the countable disjoint union $\bigsqcup_{n \in \mathbb{N}} \mathbb{R}^{I_{n + 2}}$, where $I_0 = \mathbb{N}$ and $I_{k + 1} = \mathcal{P}(I_k)$ are the iterated power sets of $\mathbb{N}$ and each $\mathbb{R}^{I_{n + 2}}$ carries the product topology.

## Description

Each summand $\mathbb{R}^{I_{n + 2}}$ is a connected Hausdorff topological additive group of cardinality $\beth_{n + 3}$, while the countable box power of $\mathbb{R}$ is a homogeneous Hausdorff space of cardinality $\beth_1 < \beth_3$. Hence the space is [Hausdorff](t2.md) and every homeomorphism preserves each summand setwise, so the homeomorphism orbits are precisely the clopen summands: the space has [open orbits](open-orbits.md) and [infinitely many orbits](finitely-many-orbits.md). Since the homeomorphism group of the countable box power of $\mathbb{R}$ embeds into that of the disjoint union in the compact-open topology, the [compact-open topology fails to make the homeomorphism group a topological group](compact-open-homeo-group.md).
