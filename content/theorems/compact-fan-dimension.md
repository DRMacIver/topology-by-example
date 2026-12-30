---
name: 'Compact fans over zero-dimensional bases have covering dimension at most one'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, zero-dimensional, dim-at-most-one]
status: lean
lean: TopologyByExample.OstaszewskiFan.dimension
---
## Statement

Let $X$ be a [zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Its compactified base $X^*$ is
[zero-dimensional](one-point-compactification-zero-dimensional-weakly-locally-compact.md),
hence [ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).
Since the [unit interval has dimension at most one](../spaces/unit-interval/dim-at-most-one.md),
the [product theorem](product-ultraparacompact-compact-dimension-one.md)
gives $\dim(X^*\times[0,1])\le 1$.

In the [quotient map](compact-fan-quotient.md) onto the fan only the
apex can have a nonsingleton fibre. Its singleton is closed and has
dimension zero. The [quotient dimension theorem](quotient-dimension-exceptional-fibres.md)
therefore preserves the bound. $\blacksquare$
