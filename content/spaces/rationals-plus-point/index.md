---
name: "Sum of the rational numbers and a point"
aliases: [rationals plus an isolated point]
construction:
  operator: sum
  args: [rationals, one-point-space]
lean:
  type: "ℚ ⊕ Unit"
  module: Mathlib.Topology.Instances.Rat
forms:
  subject: the sum of the rational numbers and a point
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the
[rational numbers](../rationals/index.md) $\mathbb{Q}$ and the
[one-point space](../one-point-space/index.md).

## Description

This space is [of second category](../../theorems/sum-second-category.md) because its isolated
point forms a nonempty open subset that is not meagre, even though the summand $\mathbb{Q}$ is
of first category. Thus being of second category is not reflected by disjoint sums.
