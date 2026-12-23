---
name: Nondegenerate spaces of cocountable copies
kind: transfer
operator: cocountable-copies
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

The space of [cocountable copies](../operators/cocountable-copies.md) of a nonempty space $X$ has
[at least two points](../properties/nondegenerate.md).

## Proof

For $x\in X$ the central point $c(x)$ and the outer point $s_0(x)$ are distinct. $\blacksquare$
