---
name: Product of the metric suspension of countably many points and the rigid square
construction:
  operator: product
  args: [countable-metric-suspension, rigid-square]
lean:
  type: TopologyByExample.UniformSpikes.Space (ℕ × Bool) true × TopologyByExample.RigidSquare
  module: TopologyByExample.Spaces.UniformSpikesSquare
forms:
  subject: the product of the metric suspension of countably many points and the rigid square
---
## Definition

Take the product $H\times K$ of the
[metric suspension of countably many points](../countable-metric-suspension/index.md) $H$ and
the [rigid square](../rigid-square/index.md) $K$.

## Description

The product has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
Its homeomorphism group with the compact-open topology
[is not a topological group](../../theorems/product-compact-open-homeo-group-first-factor.md),
since this already [fails for the first factor](../countable-metric-suspension/compact-open-homeo-group.md).
