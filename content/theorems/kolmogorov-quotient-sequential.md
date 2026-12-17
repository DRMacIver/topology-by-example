---
name: A Kolmogorov quotient is sequential iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.KolmogorovQuotient.sequentialSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is sequential](../properties/sequential.md) if and only if $X$ does.

## Proof

Because a sequence converges to $x$ in $X$ if and only if its $q$-image converges to $q(x)$ in $\operatorname{KQ}(X)$, every sequentially closed set in $X$ is automatically saturated, and sequentially closed sets correspond bijectively under $q$ and $q^{-1}$. $\blacksquare$
