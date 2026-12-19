---
name: Separability of a zero-dimensional domain and the double Boolean iterate
kind: general
concerns:
  properties: [zero-dimensional, separable, separable-compression, submetrizable, gdelta-diagonal, gdelta-points]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separability_bool_tfae
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
and write $E=C_p(X,2)$ for the [pointwise function space](../operators/pointwise-function-space.md)
with [discrete two-point target](../spaces/finite-discrete/index.md).
The following conditions are equivalent.

1. $X$ is [separable](../properties/separable.md).
2. $E$ has a [separable metrizable compression](../properties/separable-compression.md).
3. $E$ is [submetrizable](../properties/submetrizable.md).
4. $E$ has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).
5. Every point of $E$ is a [$G_\delta$ point](../properties/gdelta-points.md).
6. Some point of $E$ is a $G_\delta$ point.
7. $C_p(E,2)$ is separable.

## Proof

If $X$ is separable, restriction to a countable dense set gives
a [separable metrizable compression](pointwise-function-space-compression-separable-domain.md)
of $E$. This [implies submetrizability](separable-compression-implies-submetrizable.md),
which [gives a $G_\delta$-diagonal](submetrizable-implies-gdelta-diagonal.md).
The [sections of the diagonal](gdelta-diagonal-implies-gdelta-points.md)
give $G_\delta$ points, in particular the constant zero function.
Conversely, the [clopen modification argument](pointwise-function-space-gdelta-zero-dimensional.md)
at any one $G_\delta$ point shows that $X$ is separable.

For the last condition, $E$ is totally separated since distinct
functions differ at some coordinate. A countable dense subset of
$X$ gives countably many evaluations on $E$ separating its points,
since continuous functions agreeing on a dense set are equal. Hence
$C_p(E,2)$ is [separable](boolean-pointwise-separable.md). Conversely,
separability of $C_p(E,2)$ [gives a separable metrizable
compression](pointwise-function-space-compression-totally-separated.md)
of $E$. $\blacksquare$
