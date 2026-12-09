---
name: The closed extension of a nonempty space is not T₁
kind: transfer
operator: closed-extension
clauses:
  - [~result.t1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_t1Space
---
## Statement

If $X$ is nonempty, then $X^+$ is not [T₁](../properties/t1.md).

## Proof

Every nonempty open subset of $X^+$ contains the adjoined point $p$, so choosing $x \in X$, no open set contains $x$ without containing $p$. $\blacksquare$
