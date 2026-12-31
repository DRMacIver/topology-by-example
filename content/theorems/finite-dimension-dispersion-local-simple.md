---
name: Local simple connectivity under finite dimension and countable dispersion
kind: implication
hypotheses: [r0, finite-dimensional, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.MonotoneLight.localSimple_of_dimension
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

First suppose $X$ is $T_1$. By [finite-dimensional factorisation](finite-dimensional-light-factorisation.md),
every continuous $I^2\to X$ factors through a compact Hausdorff space
$Y$ by a surjection with connected fibres followed by a map with
totally disconnected fibres. The latter map gives
[$\dim Y\le 1$](light-map-countable-dispersion-dimension.md).
Every map of the contractible square to the circle lifts to the
real line, so $Y$ [contains no circle](monotone-image-no-circle.md).
The [square factorisation criterion](square-factorisation-local-simple.md)
gives local simple connectivity.

In general the Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md)
and inherits [finite dimension](kolmogorov-quotient-covering-dimension.md),
[a countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md),
[local path connectivity](kolmogorov-quotient-locally-path-connected.md)
and [semilocal simple connectivity](kolmogorov-quotient-semilocally-simply-connected.md).
Hence it is locally simply connected, and this property
[passes back to $X$](kolmogorov-quotient-locally-simply-connected.md). $\blacksquare$
