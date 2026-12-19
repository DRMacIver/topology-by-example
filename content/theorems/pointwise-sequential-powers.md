---
name: Which powers of a sequential function space stay sequential?
kind: general
concerns:
  properties: [developable, t1, sequential, zero-dimensional]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sequential_power_iff_countable
---
## Statement

Let $X$ be nonempty and let $Y$ be a [developable](../properties/developable.md)
[$T_1$ space](../properties/t1.md) with at least two points. Suppose $X$
or $Y$ is [zero-dimensional](../properties/zero-dimensional.md) and
$C_p(X,Y)$ is [sequential](../properties/sequential.md). Then
$C_p(X,Y)^I$ is sequential exactly when $I$ is countable.

## Proof

*Countable powers.* For countable $I$ the [product selection theorem](pointwise-strict-products.md)
gives the strict Fréchet–Urysohn property and hence sequentiality.

*Uncountable powers.* The space $C_p(X,Y)$ is $T_1$ as a subspace of $Y^X$ and two distinct
constant maps give two points. Thus an
[uncountable power lacks countable tightness](uncountable-power-tightness.md),
which [sequentiality would imply](sequential-implies-countable-tightness.md). $\blacksquare$
