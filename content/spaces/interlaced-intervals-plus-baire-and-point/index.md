---
name: "Interlaced intervals with Baire space and an isolated point"
aliases: []
construction:
  operator: sum
  args: [interlaced-intervals-plus-baire, one-point-space]
lean:
  type: "(TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) ⊕ Unit"
  module: TopologyByExample.Spaces.PolishInterlaceExamples
forms:
  subject: the sum of the interlaced intervals, Baire space and a singleton
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[interlaced intervals with Baire space](../interlaced-intervals-plus-baire/index.md)
and [a singleton](../one-point-space/index.md).

## Description

The added point is isolated. The sum still
[embeds in the real line](../../theorems/sum-embeddable-in-real-line.md)
and is not [linearly orderable](linearly-orderable.md).
