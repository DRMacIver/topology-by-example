---
name: A Sierpiński join of nonempty spaces is not R₀
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.r0
status: lean
lean: TopologyByExample.SierpinskiJoin.not_r0Space
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ is not [$R_0$](../properties/r0.md).

## Proof

Choose $x \in X$ and $y \in Y$. Every open set containing $x$ contains all of $Y$ and hence $y$, so $y$ [specialises](../operators/sierpinski-join.md) to $x$. Yet $Y$ is open and excludes $x$, so $x$ does not specialise to $y$. $\blacksquare$
