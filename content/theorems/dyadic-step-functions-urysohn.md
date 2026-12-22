---
name: The space of dyadic step functions is Urysohn iff the space is
kind: transfer
operator: dyadic-step-functions
rule: iff-all
property: urysohn
status: lean
lean: TopologyByExample.DyadicSteps.t25Space_iff
---
## Statement

The [space of dyadic step functions](../operators/dyadic-step-functions.md) $S(X)$ is [Urysohn](../properties/urysohn.md) if and only if $X$ is.

## Proof

*If $S(X)$ is Urysohn.* The property passes to subspaces, by the theorem that [subspaces of Urysohn spaces are Urysohn](subspace-urysohn.md), and the constant functions form [a copy of $X$](dyadic-step-functions-constants.md) in $S(X)$.

*If $X$ is Urysohn.* Let $f\ne g$ in $S(X)$. There is a dyadic interval $C$ on which $f$ and $g$ are constant with values $x\ne y$. Let $m=\lambda(C)$. Choose open sets $U\ni x$ and $V\ni y$ with disjoint closures. The sets $M(C,U,2m/3)$ and $M(C,V,2m/3)$ are open and contain $f$ and $g$. For every open $U$ and every $r$, the closure of $M(C,U,r)$ is contained in $\{h:\lambda(C\cap h^{-1}(\overline U))\ge r\}$, because the complement of this set is the open set $M(C,X\setminus\overline U,\lambda(C)-r)$. The disjoint sets $C\cap h^{-1}(\overline U)$ and $C\cap h^{-1}(\overline V)$ cannot both have measure at least $2m/3$. So the closures of $M(C,U,2m/3)$ and $M(C,V,2m/3)$ are disjoint. $\blacksquare$
