---
name: A space with a limit-point-compact Kolmogorov quotient is limit-point compact
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.limit-point-compact, arg1.limit-point-compact]
status: lean
lean: TopologyByExample.KolmogorovQuotient.limitPointCompact_of
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ is [limit point compact](../properties/limit-point-compact.md), then $X$ is limit point compact.

## Proof

Let $S \subseteq X$ be infinite. If $q(S)$ is infinite, it has an accumulation point $q(x)$ in $\operatorname{KQ}(X)$, and then $x$ is an accumulation point of $S$ because open sets are saturated. Otherwise some fibre $S \cap q^{-1}(z)$ is infinite, and any point in that fibre is an accumulation point of the other points in the same fibre. $\blacksquare$
