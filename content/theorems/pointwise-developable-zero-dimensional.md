---
name: Sequentiality with a developable T₁ target on a zero-dimensional domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.zero-dimensional, ~arg2.t1, ~arg2.developable, ~result.sequential, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_sequential_developable
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
and $Y$ a [developable](../properties/developable.md)
[$T_1$ space](../properties/t1.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [sequential](../properties/sequential.md), it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $Y$ has at most one point, the same holds for $C_p(X,Y)$.
Otherwise apply the [selection theorem](pointwise-strict-products.md)
to the single target $Y$. This gives even the
[strict Fréchet–Urysohn property](strict-frechet-induced.md). $\blacksquare$
