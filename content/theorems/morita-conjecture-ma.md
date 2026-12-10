---
name: Morita's conjecture M(a)
kind: general
status: lean
lean: TopologyByExample.OpenProblemTheorems.morita_M_a
concerns:
  properties: [normal, t1, discrete]
  operators: [product]
---
## Statement

If $X$ is a [normal](../properties/normal.md) [$T_1$](../properties/t1.md) space such that $X \times Y$ is normal for every normal $T_1$ space $Y$, then $X$ is [discrete](../properties/discrete.md).

## Proof

If $X$ has a non-isolated point $p$, let $\kappa$ be the least cardinality of a subset of $X \setminus \{p\}$ accumulating at $p$. By Rudin's construction of a normal Hausdorff $\kappa$-Dowker space, there exists a normal $T_1$ space $Y$ carrying a decreasing $\kappa$-sequence of closed sets with empty intersection that admits no open expansion with empty intersection. By Atsuji's reduction, $X \times Y$ fails to be normal, a contradiction. Hence every point of $X$ is isolated. $\blacksquare$
