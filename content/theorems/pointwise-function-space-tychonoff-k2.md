---
name: Compact generation on σ-compact Tychonoff domains with a path in the target
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.tychonoff-space, ~arg1.sigma-compact, ~arg2.metrizable, ~result.k2-space, arg2.totally-path-disconnected, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.pathDisconnected_or_frechet_of_sigmaCompact
---
## Statement

Suppose $X$ is [Tychonoff](../properties/tychonoff-space.md) and
[σ-compact](../properties/sigma-compact.md), and the
[metrizable](../properties/metrizable.md) space $Y$ contains a
[nonconstant path](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [compactly generated](../properties/k2-space.md), it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Take a path from $a$ to $b$ with $a\ne b$ by restricting the given
path. For a finite $F$ and a disjoint compact $B$ in $X$, multiply
continuous functions into $[0,1]$, one for each point of $F$, vanishing
there and equal to one on $B$. Composing the product with the path
gives a function equal to $a$ on $F$ and $b$ on $B$.

The [compact obstruction](pointwise-compact-obstruction.md) now shows
that every compact subspace of $X$ is scattered. Apply the
[scattered cover theorem](pointwise-function-space-scattered-cover.md)
to a countable compact cover of $X$. $\blacksquare$
