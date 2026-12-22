---
name: The space of dyadic step functions is T₁ iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: t1
status: lean
lean: TopologyByExample.DyadicSteps.t1Space_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [T₁](../properties/t1.md) if and only if $X$ is.

## Proof

*If $S(X)$ is T₁.* The property passes to subspaces, by the theorem that [subspaces of T₁ spaces are T₁](subspace-t1.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is T₁.* Let $f\ne g$ in $S(X)$. There is a dyadic interval $C$ on which $f$ and $g$ are constant with values $x\ne y$. Let $m=\lambda(C)$. The set $U=X\setminus\{y\}$ is open, so $M(C,U,2m/3)$ is open. It contains $f$, because $f(t)=x\in U$ on $C$. It does not contain $g$. $\blacksquare$
