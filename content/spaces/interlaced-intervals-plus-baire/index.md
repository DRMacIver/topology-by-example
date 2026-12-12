---
name: "Interlaced intervals with Baire space"
aliases: []
construction:
  operator: sum
  args: [interlaced-intervals, baire-space]
lean:
  type: "TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)"
  module: TopologyByExample.Spaces.PolishInterlaceExamples
forms:
  subject: the sum of the interlaced intervals and Baire space
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[interlaced intervals](../interlaced-intervals/index.md) $S$ and
[Baire space](../baire-space/index.md) $\mathbb N^{\mathbb N}$.

## Description

The sum [embeds in the real line](../../theorems/sum-embeddable-in-real-line.md).
The alternating intervals near zero in $S$ prevent any linear order from
[inducing its topology](linearly-orderable.md).
