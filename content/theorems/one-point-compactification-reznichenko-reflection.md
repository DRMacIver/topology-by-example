---
name: One-point compactification reflects the Reznichenko property
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.reznichenko, arg1.reznichenko]
status: lean
lean: TopologyByExample.ReznichenkoSpace.onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ has the [Reznichenko property](../properties/reznichenko.md),
so does $X$.

## Proof

Apply [heredity](reznichenko-hereditary.md) to the copy of $X$
in its one-point compactification. $\blacksquare$
