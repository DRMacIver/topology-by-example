---
name: 'Convergent sequence with a Sierpiński limit and the natural numbers'
aliases: []
construction:
  operator: sum
  args: [convergent-sequence-sierpinski-limit, discrete-naturals]
lean:
  type: "TopologyByExample.SequenceSierpinskiLimit ⊕ ℕ"
  module: TopologyByExample.Spaces.SierpinskiLimits
forms:
  subject: 'the disjoint sum of the convergent sequence with a Sierpiński limit and the discrete natural numbers'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [convergent sequence with a Sierpiński limit](../convergent-sequence-sierpinski-limit/index.md) and the [discrete natural numbers](../discrete-naturals/index.md).

## Description

[Exactly one point is not isolated](../../theorems/sum-almost-discrete.md). The space is [weakly locally compact](../../theorems/sum-weakly-locally-compact.md), since the first summand is [compact](../convergent-sequence-sierpinski-limit/compact.md) and the second is discrete, and [not compact](../../theorems/sum-compact.md), since the natural numbers are not. It is [not Alexandrov](../../theorems/sum-alexandrov.md), since the first summand [is not](../convergent-sequence-sierpinski-limit/alexandrov.md).
