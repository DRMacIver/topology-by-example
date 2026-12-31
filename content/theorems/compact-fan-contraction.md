---
name: 'A compact fan contracts to its apex'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, contractible, pointed-contractions]
status: lean
lean: TopologyByExample.OstaszewskiFan.pointed
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ is
[contractible](../properties/contractible.md) by a homotopy fixing its
apex.

## Proof

Write $q$ for the [quotient map](compact-fan-quotient.md) from
$X^*\times[0,1]$. At time $r$, send $q(x,t)$ to
$$
q(x,\min(t,1-r)).
$$
This fixes the apex regardless of its representative, and every other
point has a unique representative. At time zero this is the identity
and at time one it is constant.

To check continuity it matters that even outer endpoints can accumulate
at the apex when $X$ is noncompact. On $[0,1]\times X^*\times[0,1]$ the
displayed formula is continuous in all three variables. The map
$\mathrm{id}\times q$ from this product onto $[0,1]\times F(X)$ is a
continuous surjection from a compact space to a Hausdorff space, hence
quotient. The formula therefore gives a continuous homotopy on the fan.
$\blacksquare$
