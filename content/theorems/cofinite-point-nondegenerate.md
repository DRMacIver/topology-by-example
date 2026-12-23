---
name: Nondegenerate cofinite-point extensions
kind: transfer
operator: cofinite-point
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of a nonempty space $X$ has [at least
two points](../properties/nondegenerate.md).

## Proof

A point of $X$ is distinct from the added point. $\blacksquare$
