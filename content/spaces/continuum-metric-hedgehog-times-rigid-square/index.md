---
name: Product of the metric hedgehog on continuum many arms and the rigid square
construction:
  operator: product
  args: [continuum-metric-hedgehog, rigid-square]
lean:
  type: TopologyByExample.UniformSpikes.Space (ℝ × Bool) false × TopologyByExample.RigidSquare
  module: TopologyByExample.Spaces.UniformSpikesSquare
forms:
  subject: the product of the metric hedgehog on continuum many arms and the rigid square
---
## Definition

Take the product $H\times K$ of the
[metric hedgehog on continuum many arms](../continuum-metric-hedgehog/index.md) $H$ and
the [rigid square](../rigid-square/index.md) $K$.

## Description

The product has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
Its homeomorphism group with the compact-open topology
[is not a topological group](../../theorems/product-compact-open-homeo-group-first-factor.md),
since this already [fails for the first factor](../continuum-metric-hedgehog/compact-open-homeo-group.md).
