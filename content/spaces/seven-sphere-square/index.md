---
name: Square of the seven-sphere
aliases: ['$(S^7)^2$']
construction:
  operator: product
  args: [seven-sphere, seven-sphere]
lean:
  type: TopologyByExample.SevenSphere.Square
  module: TopologyByExample.Spaces.SevenSphere.PowerCharts
forms:
  subject: the square of the seven-sphere
---
## Definition

Give the Cartesian square $(S^7)^2$ of the
[seven-sphere](../seven-sphere/index.md) the product topology.

## Description

Multiplying unit octonions in each coordinate makes $(S^7)^2$ an
[H-space](../../theorems/product-h-space.md). It is
[homogeneous](../../theorems/product-homogeneous.md) and
[simply connected](../../theorems/product-simply-connected.md).
Its [integral homology is torsion-free](torsion-free-homology.md).
Vanishing of the third homology
[rules out a compatible topological group structure](admits-topological-group-structure.md).
