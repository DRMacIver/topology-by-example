---
name: A Sierpiński join is limit point compact when the upper summand is nonempty and limit point compact
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
clauses:
- - ~arg1.limit-point-compact
  - result.limit-point-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.limitPointCompact_of_left
---
## Statement

If $X$ is nonempty and [limit point compact](../properties/limit-point-compact.md), then $X \triangleleft Y$ is limit point compact.

## Proof

Pick $x_0 \in X$. Let $S \subseteq X \triangleleft Y$ be infinite. If $S \cap Y$ is infinite, then it is nonempty, and every neighbourhood of $x_0$ meets $S \setminus \{x_0\}$ inside $Y$, so $x_0$ is a limit point of $S$. Otherwise $S \cap X$ is infinite, and since $X$ is limit point compact it has a limit point in $X$, which remains a limit point of $S$ in $X \triangleleft Y$. $\blacksquare$
