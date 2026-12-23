---
name: Nondegenerate interval fans
kind: transfer
operator: interval-fan
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

The [interval fan](../operators/interval-fan.md) of a nonempty space $X$ has [at least two
points](../properties/nondegenerate.md).

## Proof

For $x\in X$ the point $(x,0)$ is distinct from the apex. $\blacksquare$
