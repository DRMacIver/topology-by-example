---
name: "Cantor set plus discrete double power set of the reals"
aliases: []
construction:
  operator: sum
  args: [cantor-set, discrete-supercontinuum]
lean:
  type: "(ℕ → Bool) ⊕ TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum"
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: "the disjoint union of the Cantor set and the discrete double power set of the reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Cantor set](../cantor-set/index.md) and the [discrete double power set of the reals](../discrete-supercontinuum/index.md).

## Description

It is a locally compact, completely metrizable, zero-dimensional space of cardinality greater than $2^{\mathfrak{c}}$ that is not scattered.
