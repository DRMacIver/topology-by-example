---
name: Periodic homeomorphisms of a space with indiscrete fibres
kind: general
concerns: {properties: [t0, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndiscreteFibres.torsion_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀ space](../properties/t0.md) $X$.
The [homeomorphism group of $Y$ is torsion](../properties/torsion-homeomorphism-group.md)
if and only if both of the following conditions hold.

* Some natural number $n$ satisfies $m_x\leq n$ for every $x\in X$.
* Every homeomorphism $d$ of $X$ satisfying $m_{d(x)}=m_x$ for every
  $x$ has finite order.

## Proof

Suppose every homeomorphism of $Y$ has finite order. Every fibre
is [finite](indiscrete-fibres-infinite-actions.md). Choose a single
cycle on each, including the identity on each singleton. Together
these give a homeomorphism, since every open set is a union of
fibres. Its order is divisible by every fibre size, giving a uniform
bound. Also, every size-preserving $d$ [lifts](indiscrete-fibres-fixed-points.md)
to a homeomorphism of $Y$. Any power which makes the lift the identity
does the same for $d$.

Conversely, a homeomorphism of $Y$ induces a size-preserving
homeomorphism of $X$, of order $k$ say. Its $k$th power upstairs
acts separately on each fibre. Each such permutation has order
dividing $n!$, so the original homeomorphism raised to $k\,n!$
is the identity. $\blacksquare$
