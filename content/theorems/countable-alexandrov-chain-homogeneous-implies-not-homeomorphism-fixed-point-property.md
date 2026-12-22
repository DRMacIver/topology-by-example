---
name: Homogeneous countable linear orders have homeomorphisms without fixed points
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, countable, homogeneous, nondegenerate]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ChainSpace.not_homeomorphismFixedPointProperty_of_homogeneous
---
## Statement

No [homogeneous](../properties/homogeneous.md), [countable](../properties/countable.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[Alexandrov](../properties/alexandrov.md), [T₀](../properties/t0.md) space with [at least two
points](../properties/nondegenerate.md) has the [homeomorphism fixed-point
property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The space $X$ [is a linear order whose open sets are the upper
sets](alexandrov-chain-linear-order.md). Its homeomorphisms are the automorphisms of the order.
Take $a<b$ in $X$. By homogeneity, every point has a greater and a smaller one.

If the order is dense, it is isomorphic to $\mathbb{Q}$ by Cantor's theorem on countable dense
linear orders without endpoints, and $q\mapsto q+1$ has no fixed point.

Otherwise some point has an immediate predecessor. By homogeneity, every point $x$ has an
immediate predecessor $p(x)$, and likewise an immediate successor. So $p$ is an automorphism
without fixed points. $\blacksquare$
