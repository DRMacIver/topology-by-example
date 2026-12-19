---
name: Sequentiality for metrizable targets on zero-dimensional domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg1.t1, ~arg2.metrizable, ~result.sequential, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_sequential_of_zeroDimensional
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
[$T_1$](../properties/t1.md), and let $Y$ be
[metrizable](../properties/metrizable.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [sequential](../properties/sequential.md), then it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $Y$ has at most one point then so does $C_p(X,Y)$. Otherwise two
distinct points of $Y$ give a closed embedding of the discrete space
$2=\{0,1\}$ into $Y$. By
[postcomposition](pointwise-function-space-postcomposition.md),
$C_p(X,2)$ embeds as a closed subspace of $C_p(X,Y)$. Hence it is
[sequential](closed-subspace-sequential.md).

The [Boolean case](boolean-pointwise-sequential.md) shows that $C_p(X,2)$
is Fréchet–Urysohn. For both targets $2$ and $Y$, the
[zero-dimensional Gerlits–Nagy theorem](gerlits-nagy-zero-dimensional.md)
characterises this property by the same condition $S_1(\Omega,\Gamma)$
on $X$. Thus $C_p(X,Y)$ is Fréchet–Urysohn. $\blacksquare$
