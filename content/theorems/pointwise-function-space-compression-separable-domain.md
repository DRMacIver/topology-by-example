---
name: A separable metrizable compression for pointwise convergence
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.separable, ~arg2.separable-compression, result.separable-compression]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separableCompression
---
## Statement

If $X$ is [separable](../properties/separable.md) and $Y$ has a
[separable metrizable compression](../properties/separable-compression.md),
then $C_p(X,Y)$ has a separable metrizable compression.

## Proof

Use the [restriction to a countable dense set](pointwise-function-space-submetrizable.md)
with $Z$ the set $Y$ in its coarser separable metrizable topology and $j$
the identity. The countable power of $Z$ is metrizable and second countable
since [separable metrizable spaces are second countable](separable-metrizable-implies-second-countable.md).
The induced topology on $C_p(X,Y)$ is therefore metrizable and second
countable, hence separable. $\blacksquare$
