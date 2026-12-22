---
name: k-Rothberger $G_\delta$ spaces have density at most the continuum
kind: implication
hypotheses: [k-rothberger, gdelta-space]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.QuotientImplications.densityAtMostContinuum_of_kRothberger_gDelta
---
## Statement

Every [k-Rothberger](../properties/k-rothberger.md) space [whose closed sets are $G_\delta$](../properties/gdelta-space.md) has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. A space whose closed sets are $G_\delta$ [is R₀](gdelta-space-implies-r0.md), so [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is k-Rothberger](kolmogorov-quotient-k-rothberger.md) and [is a $G_\delta$ space](kolmogorov-quotient-gdelta-space.md).

A k-Rothberger space is [k-Menger](k-rothberger-implies-k-menger.md), hence [Menger](k-menger-implies-menger.md) and [Lindelöf](menger-implies-lindelof.md). So $X_0$ is [hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md) and [has countable spread](hereditarily-lindelof-implies-countable-spread.md). Its points are [$G_\delta$](gdelta-space-t1-implies-gdelta-points.md), so it has [at most $\mathfrak c$ points](gdelta-points-countable-spread-implies-cardinality-at-most-c.md), and so [density at most $\mathfrak c$](cardinality-at-most-c-implies-density-at-most-c.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-density-at-most-c.md). $\blacksquare$
