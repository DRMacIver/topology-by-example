---
name: 'Countably infinite excluded point space and the natural numbers'
aliases: []
construction:
  operator: sum
  args: [excluded-point-naturals, discrete-naturals]
lean:
  type: "TopologyByExample.OpenExtension ℕ ⊕ ℕ"
  module: TopologyByExample.Theorems.ExcludedPointTopologies
forms:
  subject: 'the disjoint sum of the countably infinite excluded point space and the discrete natural numbers'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [countably infinite excluded point space](../excluded-point-naturals/index.md) and the [discrete natural numbers](../discrete-naturals/index.md).

## Description

[Exactly one point is not isolated](../../theorems/sum-almost-discrete.md). The space is [Alexandrov](../../theorems/sum-alexandrov.md), since both summands are, and [not compact](../../theorems/sum-compact.md), since the natural numbers are not.
