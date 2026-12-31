---
name: 'First-countable R₀ Lindelöf Σ-spaces have at most continuum many classes of indistinguishable points'
kind: general
concerns:
  properties: [lindelof-sigma, first-countable, r0, cardinality-at-most-c]
status: lean
lean: TopologyByExample.LindelofSigma.first_quotient
---
## Statement

In a [first-countable](../properties/first-countable.md) [R₀](../properties/r0.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md), the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has cardinality at most $\mathfrak c$.

## Proof

The quotient is a [continuous image](lindelof-sigma-continuous-images.md)
and hence a Lindelöf Σ-space.
It is [first countable](kolmogorov-quotient-first-countable.md)
and [T₁](kolmogorov-quotient-r0.md), so it has
[$G_\delta$ points](first-countable-t1-implies-gdelta-points.md).
The [cardinality bound for these spaces](gdelta-points-lindelof-sigma-imply-cardinality-at-most-c.md)
applies. $\blacksquare$
