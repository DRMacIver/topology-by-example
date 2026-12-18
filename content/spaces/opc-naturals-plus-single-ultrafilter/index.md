---
name: Convergent sequence plus single ultrafilter space
aliases: []
construction:
  operator: sum
  args: [opc-discrete-naturals, single-ultrafilter]
lean:
  type: OnePoint ℕ ⊕ TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)
  module: TopologyByExample.Spaces.SingleUltrafilter
forms:
  subject: the disjoint union of a convergent sequence and the single ultrafilter space
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [one-point compactification of the discrete natural numbers](../opc-discrete-naturals/index.md) and the [single ultrafilter space](../single-ultrafilter/index.md).

## Description

It is countable, scattered, and cosmic, has nontrivial convergent sequences coming from the convergent-sequence summand, and fails to be sequential because the ultrafilter summand is not sequential.
