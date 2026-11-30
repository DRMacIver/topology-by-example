---
name: A product of two nonempty spaces is totally path disconnected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: totally-path-disconnected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.totallyPathDisconnectedSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ and $Y$ are both totally path disconnected.

## Proof

*If $X$ and $Y$ are totally path disconnected.* Let $\gamma$ be a path in $X \times Y$. Its compositions with the two projections are paths in $X$ and in $Y$, so they are constant, and hence $\gamma$ is constant.

*If $X \times Y$ is totally path disconnected.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. If $\gamma$ is a path in $X$, then $t \mapsto (\gamma(t), y_0)$ is a path in $X \times Y$, so it is constant, and hence $\gamma$ is constant. Exchanging the roles of $X$ and $Y$, with a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so totally path disconnected, whatever $X$ is.
