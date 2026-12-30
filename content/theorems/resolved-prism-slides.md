---
name: 'Homeomorphisms of a resolved prism that fix its axis'
kind: general
concerns:
  properties: [countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.LuzinResolution.Model.uncountable_motion
---
## Statement

Let $Y$ be any subspace of the [resolved prism](resolved-prism.md)
containing every point of positive height. Its homeomorphism group
is [uncountable](../properties/countable-homeomorphism-group.md),
[nonabelian](../properties/abelian-homeomorphism-group.md) and
contains an [element of infinite order](../properties/torsion-homeomorphism-group.md).
There is no restriction on the sites.

## Proof

For $-1\le r\le 1$, leave $u,v$ unchanged and replace $t$ by
$$
s_r(t,v)=t+r\max(0,v-\tfrac12)(1-|t|).
$$
At positive height there is a unique lift. Fix every point at
height zero. This is continuous since it is the identity for
$v\le 1/2$. On each horizontal interval it is piecewise affine,
strictly increasing and fixes both endpoints. It gives a continuous
bijection of the compact Hausdorff resolution, hence a homeomorphism.
It preserves $Y$ in both directions.

On the top face the point with $(t,u)=(0,0)$ goes to $(r/2,0)$,
giving uncountably many distinct images. Applying the slides with
$r=1$ then $r=-1$ gives $t=1/4$ at this point. Reversing the order
gives $t=-1/4$. The slide with $r=1$ has infinite order, since it
acts on the nonnegative half of the top face by $t\mapsto(1+t)/2$,
whose iterates at zero increase strictly. $\blacksquare$
