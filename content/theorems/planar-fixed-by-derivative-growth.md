---
name: 'A derivative bound in terms of distance to a plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_derivative_growth
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose
$F$ maps an open neighbourhood $U$ of $K$ into the plane,
$F(K)\subseteq K$ and $F$ is real differentiable on $U$.
If for some $M\ge0$ the operator norm of its differential satisfies
$$
 \|DF(z)\|\le 1+M\operatorname{dist}(z,K)\qquad(z\in U),
$$
then $F$ has a fixed point in $K$.

## Proof

Choose $r>0$ so small that the open $r$-neighbourhood of $K$
lies in $U$. For $x,y\in K$ with $|x-y|<r$, the derivative
has norm at most $1+Mr$ on the segment from $x$ to $y$.
The mean value estimate gives
$$
 |F(x)-F(y)|\le(1+Mr)|x-y|\le |x-y|+(M+1)r^2.
$$
This works at every sufficiently small $r$, so the
[quadratic scale criterion](planar-fixed-by-quadratic-scales.md)
gives a fixed point. $\blacksquare$
