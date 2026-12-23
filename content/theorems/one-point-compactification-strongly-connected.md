---
name: One-point compactifications of strongly connected spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strongly-connected, arg1.compact, result.strongly-connected]
status: lean
lean: TopologyByExample.stronglyConnectedSpace_onePoint
lean_proof: "fun _ ↦ or_iff_not_imp_left.mpr fun h ↦ TopologyByExample.stronglyConnectedSpace_onePoint h"
---
## Statement

If $X$ is [strongly connected](../properties/strongly-connected.md) and not
[compact](../properties/compact.md), then its [one-point
compactification](../operators/one-point-compactification.md) $X^*$ is strongly connected.

## Proof

Since $X$ is not compact, $\{\infty\}$ is not open, and $X$ is dense in $X^*$. A continuous function
$f\colon X^*\to\mathbb R$ is constant on $X$, with value $c$ say. The closed set $f^{-1}(c)$
contains the dense set $X$, so $f$ is constant. $\blacksquare$
