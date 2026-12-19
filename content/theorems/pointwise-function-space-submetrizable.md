---
name: Submetrizability for pointwise convergence on a separable domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.separable, ~arg2.submetrizable, result.submetrizable]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.submetrizable
---
## Statement

If $X$ is [separable](../properties/separable.md) and $Y$ is
[submetrizable](../properties/submetrizable.md), then $C_p(X,Y)$
is submetrizable.

## Proof

Let $D$ be a countable dense subset of $X$ and $j:Y\to Z$ a continuous
injection into a metrizable space. The map
$$
  C_p(X,Y)\longrightarrow Z^D,\qquad f\longmapsto (j(f(x)))_{x\in D}
$$
is continuous by continuity of the evaluations. It is injective, since
two continuous maps from $X$ to the Hausdorff space $Z$ agreeing on $D$
agree everywhere and $j$ is injective. Pulling back the metrizable
topology of the countable product gives a coarser metrizable topology
on $C_p(X,Y)$. $\blacksquare$
