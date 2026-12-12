---
name: Every cofinite refinement is T₁
kind: transfer
operator: cofinite-refinement
clauses:
  - [result.t1]
status: lean
lean: instance
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is
[T₁](../properties/t1.md).

## Proof

The complement of a singleton is a basic open set, obtained by removing one point from
$X$. $\blacksquare$
