---
name: One-point compactification preserves being of second category
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.second-category, result.second-category]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.secondCategory_onePoint
---
## Statement

If $X$ is of [second category](../properties/second-category.md), then its
[one-point compactification](../operators/one-point-compactification.md) $X^*$ is of second
category.

## Proof

The inclusion $X \hookrightarrow X^*$ is an open embedding. If $X^*$ were meagre in itself, then
the preimage of $X^*$ under this open continuous map, namely $X$, would be meagre in $X$,
contradicting the hypothesis that $X$ is of second category. $\blacksquare$
