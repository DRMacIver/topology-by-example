---
name: 'The refined Stone–Čech product reflects countable type'
kind: transfer
operator: h-closed-envelope
clauses:
  - [~arg1.tychonoff-space, ~result.countable-type, arg1.countable-type]
status: lean
lean: TopologyByExample.HClosedEnvelope.countableType
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[refined Stone–Čech product](../operators/h-closed-envelope.md) is
[of countable type](../properties/countable-type.md), then $X$ is of
countable type.

## Proof

The canonical map of $X$ into the limit level is a
[closed embedding](h-closed-envelope-embedding.md). It is therefore
proper, so the [proper preimage theorem](countable-type-proper-preimages.md)
applies. $\blacksquare$
