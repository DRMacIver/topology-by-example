---
name: Nondegenerate spaces with attached lines
kind: transfer
operator: attached-lines
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

For nonempty $X$, the space $L(X)$ obtained by [attaching a line at every
point](../operators/attached-lines.md) has [at least two points](../properties/nondegenerate.md).

## Proof

For $x\in X$ the points $(x,0)$ and $(x,1)$ are distinct. $\blacksquare$
