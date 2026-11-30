---
name: The closed extension of a nonempty space is not R₀
kind: transfer
operator: closed-extension
clauses:
  - [~result.r0]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_r0Space
---
## Statement

If $X$ is nonempty, then $X^+$ is not [R₀](../properties/r0.md).

## Proof

Choose a point $x \in X$, which is possible since $X$ is nonempty. Every open set
containing $x$ is nonempty, so it contains $p$; hence $x \in \overline{\{p\}}$.
But $\{p\}$ is an open set containing $p$ and not $x$, so
$p \notin \overline{\{x\}}$. $\blacksquare$

The condition is needed: the closed extension of the empty space is the one-point
space $\{p\}$, which is R₀.
