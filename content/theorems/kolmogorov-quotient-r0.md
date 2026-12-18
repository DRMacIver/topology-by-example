---
name: The Kolmogorov quotient is T₁ iff the space is R₀
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.r0, result.t1]
  - [~result.t1, arg1.r0]
status: lean
lean: TopologyByExample.KolmogorovQuotient.t1Space_iff_r0Space_clause
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is [T₁](../properties/t1.md) if and only if $X$ is [R₀](../properties/r0.md).

## Proof

A space is R₀ precisely when its specialisation preorder is symmetric, which holds if and only if every point-closure is a single topological indistinguishability class, i.e. every singleton in $\operatorname{KQ}(X)$ is closed. $\blacksquare$
