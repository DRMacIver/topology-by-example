---
name: Finite support extensions are ultraconnected
kind: transfer
operator: finite-support-extension
clauses:
  - [result.ultraconnected]
status: lean
lean: TopologyByExample.FiniteSupportExtension.ultraconnected
---
## Statement

Every [finite support extension](../operators/finite-support-extension.md)
is [ultraconnected](../properties/ultraconnected.md).

## Proof

Given two nonempty closed sets, choose a point in each. Every open
neighbourhood of the vertex indexed by the union of their supports
contains both points. Thus this vertex belongs to both closed sets.
$\blacksquare$
