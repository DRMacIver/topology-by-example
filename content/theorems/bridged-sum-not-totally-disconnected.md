---
name: A bridged sum is never totally disconnected
kind: transfer
operator: bridged-sum
clauses:
  - [~result.totally-disconnected]
status: lean
lean: TopologyByExample.BridgedSum.not_totallyDisconnected
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$
is never [totally disconnected](../properties/totally-disconnected.md).

## Proof

The joining interval embeds in the sum. Its image is a connected
subset containing two distinct endpoints. $\blacksquare$
