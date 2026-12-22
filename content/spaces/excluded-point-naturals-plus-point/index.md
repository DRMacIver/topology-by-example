---
name: 'Countably infinite excluded point space and an isolated point'
aliases: []
construction:
  operator: sum
  args: [excluded-point-naturals, one-point-space]
lean:
  type: "TopologyByExample.OpenExtension ℕ ⊕ Unit"
  module: TopologyByExample.Theorems.ExcludedPointTopologies
forms:
  subject: 'the disjoint sum of the countably infinite excluded point space and an isolated point'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [countably infinite excluded point space](../excluded-point-naturals/index.md) and a [one-point space](../one-point-space/index.md).

## Description

[Exactly one point is not isolated](../../theorems/sum-almost-discrete.md). The space is [Alexandrov](../../theorems/sum-alexandrov.md) and [compact](../../theorems/sum-compact.md), since both summands are.
