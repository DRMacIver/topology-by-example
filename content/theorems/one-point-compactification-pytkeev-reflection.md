---
name: One-point compactification reflects the Pytkeev property
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.pytkeev, arg1.pytkeev]
status: lean
lean: TopologyByExample.PytkeevSpace.onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ has the [Pytkeev property](../properties/pytkeev.md), then
so does $X$.

## Proof

The complement of the added point is a copy of $X$.
Apply [heredity](pytkeev-subspaces.md). $\blacksquare$
