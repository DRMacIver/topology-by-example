---
name: "The $S_3$-decorated suspension of a nonempty space is not T₁"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~result.t1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.DecoratedSuspension.not_t1Space
---
## Statement

If $X$ is nonempty, then [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ is not [T₁](../properties/t1.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every open set containing $p$
contains $x$, so $\{x\}$ is not closed in $S_{S_3}(X)$. $\blacksquare$
