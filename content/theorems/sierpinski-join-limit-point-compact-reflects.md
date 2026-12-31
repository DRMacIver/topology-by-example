---
name: A Sierpiński join reflects limit point compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.limit-point-compact
  - arg1.limit-point-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.limitPointCompact_left
---
## Statement

If $X \triangleleft Y$ is [limit point compact](../properties/limit-point-compact.md), then $X$ is limit point compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and limit point compactness is closed hereditary. $\blacksquare$
