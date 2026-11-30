---
name: A product of two nonempty spaces is strongly connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: strongly-connected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.stronglyConnectedSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [strongly connected](../properties/strongly-connected.md) if and only if $X$ and $Y$ are both strongly connected.

## Proof

*If $X$ and $Y$ are strongly connected.* Let $f$ be a continuous real function on $X \times Y$, and let $(x, y)$ and $(x', y')$ be points of $X \times Y$. The function $u \mapsto f(u, y)$ is continuous on $X$, so it is constant, and $f(x, y) = f(x', y)$. The function $v \mapsto f(x', v)$ is continuous on $Y$, so it is constant, and $f(x', y) = f(x', y')$. So $f$ is constant.

*If $X \times Y$ is strongly connected.* Let $f$ be a continuous real function on $X$, and let $\pi : X \times Y \to X$ be the projection. Then $f \circ \pi$ is continuous, so it is constant. Since $Y$ is nonempty, $\pi$ is surjective, so $f$ is constant. Exchanging the roles of $X$ and $Y$, using that $X$ is nonempty, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so strongly connected, whatever $X$ is.
