---
name: σ-compact pointwise function spaces on finite domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.finite, ~arg1.t1, ~arg2.sigma-compact, result.sigma-compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sigmaCompact_of_finite
---
## Statement

If $X$ is [finite](../properties/finite.md) and
[$T_1$](../properties/t1.md), and $Y$ is
[σ-compact](../properties/sigma-compact.md), then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is σ-compact.

## Proof

Every finite $T_1$ space is discrete, so $C_p(X,Y)=Y^X$.
Cover $Y$ by an increasing sequence of compact sets $K_n$,
taking successive finite unions of a countable compact cover. Each $K_n^X$
is compact and every function has finite range, contained in some
$K_n$. Thus the $K_n^X$ cover $C_p(X,Y)$. $\blacksquare$
