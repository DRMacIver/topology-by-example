---
name: '$\alpha_4$ implies $\alpha_2$ in pointwise function spaces on strongly zero-dimensional domains'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.strongly-zero-dimensional, ~arg2.pseudometrizable, ~result.alpha-4, result.alpha-2]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_of_strong_domain
---
## Statement

Let $X$ be [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and $Y$ be [pseudometrizable](../properties/pseudometrizable.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_2$](../properties/alpha-2.md).

## Proof

Choose a compatible pseudometric. If all distances vanish, every
diagonal converges to the given point and [this suffices](alpha-2-of-sequence-diagonal.md).
Otherwise take $a,b$ at positive distance. A ball about $a$ misses $b$.
The [clopen test construction](pointwise-alpha-strong-tests.md) works
for this pair, so the [two-value test](pointwise-alpha-tests.md)
applies with $Z=Y$. $\blacksquare$
