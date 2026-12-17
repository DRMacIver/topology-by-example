---
name: Finite support extensions preserve countability and infinitude
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.countable, result.countable]
  - [~result.finite, arg1.finite]
status: lean
lean: TopologyByExample.FiniteSupportExtension.countable_of_countable
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.countable_of_countable,
  fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.FiniteSupportExtension.infinite_of_infinite hn h⟩
---
## Statement

The [finite support extension](../operators/finite-support-extension.md) of a
[countable](../properties/countable.md) space is countable, and that of an
infinite space is infinite.

## Proof

A countable set has only countably many finite subsets, so only countably
many vertices are added. All original points remain distinct. $\blacksquare$
