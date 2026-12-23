---
name: Closed extensions are strongly Choquet
kind: transfer
operator: closed-extension
clauses:
  - [result.strongly-choquet]
status: lean
lean: TopologyByExample.ClosedExtension.stronglyChoquetSpace
---
## Statement

The [closed extension](../operators/closed-extension.md) of every topological space is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Every nonempty open set contains the added point. So however the game is played, the added point belongs to all the
open sets. $\blacksquare$
