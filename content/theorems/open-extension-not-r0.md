---
name: The open extension of a nonempty space is not R₀
kind: transfer
operator: open-extension
clauses:
  - [~result.r0]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_r0Space
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [R₀](../properties/r0.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. The only open set containing $p$ is $X^{\triangledown}$, which contains $x$, so $p$ lies in the closure of $\{x\}$. But the open set $X$ contains $x$ and not $p$, so $x$ does not lie in the closure of $\{p\}$.

The condition is needed: the open extension of the empty space is a single point, which is R₀. $\blacksquare$
