---
name: '$G_\delta$ Lindelöf Σ-spaces have at most continuum many classes of indistinguishable points'
kind: general
concerns:
  properties: [lindelof-sigma, gdelta-space, cardinality-at-most-c]
status: lean
lean: TopologyByExample.LindelofSigma.gdelta_quotient
---
## Statement

In a [$G_\delta$](../properties/gdelta-space.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md), the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has cardinality at most $\mathfrak c$.

## Proof

The quotient is a [continuous image](lindelof-sigma-continuous-images.md)
and hence a Lindelöf Σ-space.
It is a [$G_\delta$ space](kolmogorov-quotient-gdelta-space.md)
and the original space is [R₀](gdelta-space-implies-r0.md), so the quotient is T₁
by the [R₀ test](kolmogorov-quotient-r0.md). Thus it has
[$G_\delta$ points](gdelta-space-t1-implies-gdelta-points.md).
The [cardinality bound for these spaces](gdelta-points-lindelof-sigma-imply-cardinality-at-most-c.md)
applies. $\blacksquare$
