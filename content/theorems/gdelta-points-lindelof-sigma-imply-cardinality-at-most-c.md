---
name: Lindelöf Σ-spaces with $G_\delta$ points have size at most the continuum
kind: implication
hypotheses: [gdelta-points, lindelof-sigma]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.cardinality_of_gdeltaPoints
---
## Statement

Every [Lindelöf Σ-space](../properties/lindelof-sigma.md) with
[$G_\delta$ points](../properties/gdelta-points.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Let $X$ be such a space. Each compact subspace inherits $G_\delta$
points by restricting the open sets defining its singletons. It
therefore has [size at most $\mathfrak c$](compact-gdelta-points-implies-cardinality-at-most-c.md).

Since $G_\delta$ points [imply T₁](gdelta-points-implies-t1.md), the
[bound from compact subsets](lindelof-sigma-cardinality-from-compact-subsets.md)
gives $|X|\leq\mathfrak c\cdot\mathfrak c=\mathfrak c$. $\blacksquare$
