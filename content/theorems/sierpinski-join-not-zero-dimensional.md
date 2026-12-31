---
name: A Sierpiński join of nonempty spaces is not zero-dimensional
kind: transfer
operator: sierpinski-join
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.zero-dimensional
status: lean
lean: TopologyByExample.SierpinskiJoin.not_zeroDimensionalSpace
---
## Statement

If $X$ and $Y$ are nonempty, then $X \triangleleft Y$ is not [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Since $X$ and $Y$ are nonempty, $X \triangleleft Y$ is [connected](sierpinski-join-connected.md), so its only clopen subsets are $\emptyset$ and $X \triangleleft Y$. The nonempty proper subset $Y$ is open in $X \triangleleft Y$ and cannot be a union of clopen sets. $\blacksquare$
