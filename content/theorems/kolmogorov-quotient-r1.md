---
name: The Kolmogorov quotient is Hausdorff iff the space is R₁
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.r1, result.t2]
  - [~result.t2, arg1.r1]
status: lean
lean: TopologyByExample.KolmogorovQuotient.t2Space_iff_r1Space_clause
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is [Hausdorff](../properties/t2.md) if and only if $X$ is [R₁](../properties/r1.md).

## Proof

Open sets in $X$ are saturated with respect to topological indistinguishability, so two topologically distinguishable points of $X$ admit disjoint open neighbourhoods if and only if their images in $\operatorname{KQ}(X)$ do. $\blacksquare$
