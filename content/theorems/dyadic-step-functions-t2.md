---
name: The space of dyadic step functions is Hausdorff iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: t2
status: lean
lean: TopologyByExample.DyadicSteps.t2Space_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is.

## Proof

*If $S(X)$ is Hausdorff.* The property passes to subspaces, by the theorem that [subspaces of Hausdorff spaces are Hausdorff](subspace-t2.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is Hausdorff.* Let $f\ne g$ in $S(X)$. There is a dyadic interval $C$ on which $f$ and $g$ are constant with values $x\ne y$. Let $m=\lambda(C)$. Choose disjoint open sets $U\ni x$ and $V\ni y$. Then $M(C,U,2m/3)$ and $M(C,V,2m/3)$ are open sets that contain $f$ and $g$. They are disjoint, because the disjoint sets $C\cap h^{-1}(U)$ and $C\cap h^{-1}(V)$ cannot both have measure more than $2m/3$. $\blacksquare$
