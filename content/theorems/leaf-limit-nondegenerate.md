---
name: Nondegenerate leaf limit extensions
kind: transfer
operator: leaf-limit
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

The [leaf limit extension](../operators/leaf-limit.md) of a nonempty space $X$ has [at least two
points](../properties/nondegenerate.md).

## Proof

A point $x\in X$ is distinct from its leaf $x'$. $\blacksquare$
