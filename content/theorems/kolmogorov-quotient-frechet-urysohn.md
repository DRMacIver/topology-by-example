---
name: A Kolmogorov quotient is Fréchet–Urysohn iff the space is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.KolmogorovQuotient.frechetUrysohnSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $\operatorname{KQ}(X)$ [is Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if $X$ does.

## Proof

Because $q$ is inducing and $q^{-1}$ preserves closures, a sequence $(x_n)$ converges to $x$ in $X$ if and only if $(q(x_n))$ converges to $q(x)$ in $\operatorname{KQ}(X)$, allowing convergent sequences witnessing closure points to be pushed forward and lifted termwise. $\blacksquare$
