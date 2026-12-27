---
name: 'Closed extensions are almost P-spaces'
kind: transfer
operator: closed-extension
clauses:
  - [result.almost-p-space]
status: lean
lean: TopologyByExample.ClosedExtension.almostP
---
## Statement

The [closed extension](../operators/closed-extension.md) of any
space is an [almost P-space](../properties/almost-p-space.md).

## Proof

Each nonempty open set contains the added point, which is isolated.
Thus every nonempty $G_\delta$ set contains the open singleton at
that point. $\blacksquare$
