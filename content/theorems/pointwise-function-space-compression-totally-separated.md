---
name: A compression of a totally separated domain from a dense set of functions
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg2.metrizable, ~arg2.second-countable, ~result.separable, arg1.separable-compression, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.compression_of_totallySeparated
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md) and
$Y$ a [second countable](../properties/second-countable.md)
[metrizable](../properties/metrizable.md) space with at least two
points. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [separable](../properties/separable.md), then $X$ has
a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Let $D$ be a countable dense set of functions. Given distinct points
$x,y\in X$, a clopen set separates them. The map taking two distinct
constant values on this set and its complement belongs to $C_p(X,Y)$.
Thus the open set of functions $f$ with $f(x)\ne f(y)$ is nonempty,
so some member of $D$ separates $x$ and $y$.

It follows that $x\mapsto (f(x))_{f\in D}$ is a continuous injection
into the second countable metrizable space $Y^D$. The topology it
induces on $X$ is coarser than or equal to the original topology and
is separable and metrizable. $\blacksquare$
