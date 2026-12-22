---
name: 'Excluded point topology on three points and the discrete double power set of the reals'
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, discrete-supercontinuum]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum"
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: 'the disjoint sum of the excluded point topology on three points and the discrete double power set of the reals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on three points](../excluded-point-countable/index.md) and the [discrete double power set of the reals](../discrete-supercontinuum/index.md). The points of the first summand are $0$, $1$ and $p$, and its open sets are the whole summand and the sets that do not contain $p$.

## Description

The space is of cardinality greater than $2^{\mathfrak c}$. It has [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md), and it is [locally finite](../../properties/locally-finite.md), because one summand is finite and every point of the other is isolated. It is [normal](../../theorems/sum-normal.md) and [not extremally disconnected](../../theorems/sum-extremally-disconnected.md).
