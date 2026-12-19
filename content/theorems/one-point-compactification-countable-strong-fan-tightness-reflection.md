---
name: One-point compactification reflects countable strong fan tightness
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.countable-strong-fan-tightness, arg1.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md),
so does $X$.

## Proof

The inclusion of $X$ is an embedding. Apply
[heredity](fan-tightness-hereditary.md) to this subspace. $\blacksquare$
