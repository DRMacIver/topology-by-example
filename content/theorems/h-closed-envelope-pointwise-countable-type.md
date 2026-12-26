---
name: 'The refined Stone–Čech product reflects pointwise countable type'
kind: transfer
operator: h-closed-envelope
clauses:
  - [~arg1.tychonoff-space, ~result.pointwise-countable-type, arg1.pointwise-countable-type]
status: lean
lean: TopologyByExample.HClosedEnvelope.pointwiseCountableType
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[refined Stone–Čech product](../operators/h-closed-envelope.md) is
[of pointwise countable type](../properties/pointwise-countable-type.md),
then $X$ is of pointwise countable type.

## Proof

The canonical map into the limit level is a
[closed embedding](h-closed-envelope-embedding.md), hence proper.
Pull the pointwise condition back by the
[proper preimage theorem](pointwise-countable-type-proper-preimages.md). $\blacksquare$
