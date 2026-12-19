---
name: The countable chain condition for totally separated targets
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.totally-separated, ~arg2.separable, result.countable-chain-condition]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ccc_of_totallySeparated_target
---
## Statement

For any space $X$ and any [totally separated](../properties/totally-separated.md)
[separable](../properties/separable.md) space $Y$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ satisfies the [countable chain condition](../properties/countable-chain-condition.md).
This holds in particular for Boolean functions on any space.

## Proof

Let $q\colon X\to Q(X)$ be the map to the
[clopen image](pointwise-function-space-clopen-image.md).
The space $Q(X)$ is totally separated since distinct points differ
in some clopen coordinate. Thus $C_p(Q(X),Y)$
[satisfies the countable chain condition](pointwise-function-space-ccc-totally-separated-domain.md).

Pullback along $q$ is continuous by pointwise convergence and has
dense image. Indeed, take $f\in C_p(X,Y)$. Points with distinct
$f$-values are separated by the inverse image of a clopen set in $Y$,
so $f$ is constant on the fibres of $q$. For finite $F\subseteq X$
we can therefore prescribe the value $f(x)$ at each $q(x)$ for $x\in F$.
By [clopen interpolation](pointwise-function-space-dense-clopen.md)
a continuous $g\colon Q(X)\to Y$ takes all these values. Then
$g\circ q$ agrees with $f$ on $F$.

Consequently any disjoint family of nonempty open sets in $C_p(X,Y)$
pulls back to a disjoint family of the same size of nonempty open sets
in $C_p(Q(X),Y)$, hence is countable. $\blacksquare$
