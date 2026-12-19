---
name: Separability of the domain from the zero function
kind: general
concerns:
  properties: [completely-regular, separable, separable-compression, submetrizable, gdelta-diagonal, gdelta-points]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separability_tfae
---
## Statement

For a [completely regular](../properties/completely-regular.md) space $X$,
write $C_p(X)$ for the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,\mathbb R)$. The following are equivalent.

1. $X$ is [separable](../properties/separable.md).
2. $C_p(X)$ has a [separable metrizable compression](../properties/separable-compression.md).
3. $C_p(X)$ is [submetrizable](../properties/submetrizable.md).
4. $C_p(X)$ has a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).
5. Every point of $C_p(X)$ is a [$G_\delta$ point](../properties/gdelta-points.md).
6. The zero function is a $G_\delta$ point of $C_p(X)$.
7. $C_p(C_p(X))$ is separable.

## Proof

*From separability to the zero function.* Restriction to a countable
dense subset of $X$ gives a
[separable metrizable compression](pointwise-function-space-compression-separable-domain.md)
of $C_p(X)$. Such a compression
[gives submetrizability](separable-compression-implies-submetrizable.md),
which [gives a $G_\delta$-diagonal](submetrizable-implies-gdelta-diagonal.md).
Taking [sections of the diagonal](gdelta-diagonal-implies-gdelta-points.md)
gives $G_\delta$ points, in particular the zero function.

*From the zero function to separability.* Apply the
[constant function argument](pointwise-function-space-gdelta-points-separable-domain.md)
with the path from $1$ to $0$ in the real line. The coordinates used by
countably many basic neighbourhoods isolating zero form a countable dense
subset of $X$.

*The double iterate.* A separable metrizable compression of $C_p(X)$
[makes $C_p(C_p(X))$ separable](pointwise-function-space-separable.md).
Conversely $C_p(X)$ is [completely regular](pointwise-function-space-completely-regular.md)
and [$T_1$](pointwise-function-space-t1.md), so separability of the second
iterate [gives the compression](pointwise-function-space-separable-compression.md)
of the first. $\blacksquare$
