---
name: A Sierpiński join of nonempty spaces is not bihomogeneous
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_not_bihomogeneous
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ is not [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Choose $x \in X$ and $y \in Y$. Then $y$ [specialises](../operators/sierpinski-join.md) to $x$, whereas $x$ does not specialise to $y$. Since every autohomeomorphism preserves specialisation, no autohomeomorphism swaps $x$ and $y$. $\blacksquare$
