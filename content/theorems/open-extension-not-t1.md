---
name: The open extension of a nonempty space is not T₁
kind: transfer
operator: open-extension
clauses:
  - [~result.t1]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_t1Space
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [T₁](../properties/t1.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every open set containing $p$ is $X^{\triangledown}$, which contains $x$; so no open set contains $p$ but not $x$.

The condition is needed: the open extension of the empty space is a single point, which is T₁. $\blacksquare$
