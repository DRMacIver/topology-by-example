---
name: A Sierpiński join of nonempty spaces is not strongly 2-homogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_stronglyTwoHomogeneous
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ is not [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

Choose $x \in X$ and $y \in Y$. Since $y$ [specialises](../operators/sierpinski-join.md) to $x$ and $x$ does not specialise to $y$, no autohomeomorphism maps $(x, y)$ to $(y, x)$. $\blacksquare$
