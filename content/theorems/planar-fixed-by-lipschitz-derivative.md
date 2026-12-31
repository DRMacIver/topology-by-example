---
name: 'A bound of one on the derivative along a plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_lipschitz_derivative
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let $F$
map an open neighbourhood $U$ of $K$ into the plane with
$F(K)\subseteq K$. Assume $F$ is real differentiable on $U$
and its derivative is Lipschitz on $U$ in the operator norm.

If $\|DF(x)\|\le1$ for all $x\in K$, then $F$ has a fixed point
in $K$.

## Proof

Let $M$ be a Lipschitz constant for $DF$. For $z\in U$ choose
$x\in K$ nearest to $z$, using compactness. Then
$$
 \|DF(z)\|\le\|DF(x)\|+\|DF(z)-DF(x)\|
 \le1+M\operatorname{dist}(z,K).
$$
Apply the [derivative growth criterion](planar-fixed-by-derivative-growth.md).
$\blacksquare$
