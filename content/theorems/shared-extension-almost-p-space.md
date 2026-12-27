---
name: 'Every shared extension is an almost P-space'
kind: transfer
operator: shared-extension
clauses:
  - [result.almost-p-space]
status: lean
lean: TopologyByExample.SharedExtension.almostP
---
## Statement

The [shared extension](../operators/shared-extension.md) $H(X)$
is an [almost P-space](../properties/almost-p-space.md).

## Proof

Each shared point belongs to every neighbourhood of every original
point. All the added points are isolated, so apply the
[isolated point criterion](almost-p-from-isolated-specialisations.md). $\blacksquare$
