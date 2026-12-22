---
name: kω₁ R₀ G_δ-spaces have density at most the continuum
kind: implication
hypotheses: [k-omega-1-space, gdelta-space, r0]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.densityAtMostContinuum_of_kOmega_gDelta
---
## Statement

Every [kω₁](../properties/k-omega-1-space.md) [R₀](../properties/r0.md) space [whose closed sets are $G_\delta$](../properties/gdelta-space.md) has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is a $k_{\omega,1}$-space](kolmogorov-quotient-k-omega-1-space.md) and [is a $G_\delta$ space](kolmogorov-quotient-gdelta-space.md).

In the T₁ space $X_0$ points are [G<sub>δ</sub>](gdelta-space-t1-implies-gdelta-points.md), and it [has countable spread](gdelta-space-k-omega-1-space-implies-countable-spread.md). Hence it has [at most $\mathfrak c$ points](gdelta-points-countable-spread-implies-cardinality-at-most-c.md), and so density at most $\mathfrak c$. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-density-at-most-c.md). $\blacksquare$
