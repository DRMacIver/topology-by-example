---
name: Fixed points of homeomorphisms of spaces with indiscrete fibres
kind: general
concerns: {properties: [homeomorphism-fixed-point-property, t0]}
status: lean
lean: TopologyByExample.IndiscreteFibres.hfpp_iff
---
## Statement

Suppose $p:Y\to X$ exhibits $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀ space](../properties/t0.md) $X$.
Then $Y$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
if and only if each homeomorphism $d$ of $X$ satisfying
$m_{d(x)}=m_x$ for every $x$ fixes some $x$ with $m_x=1$.

## Proof

The fibres are precisely the classes of topologically indistinguishable
points. Each homeomorphism of $Y$ therefore permutes these fibres,
preserving their sizes. The induced bijection on $X$ is a homeomorphism,
as openness can be tested by pulling back to $Y$. A singleton fibre fixed
setwise gives a fixed point.

Conversely, any size-preserving $d$ lifts to a homeomorphism of $Y$.
Choose a bijection from each fibre to the fibre over its image.
Whenever a nonsingleton fibre is fixed setwise, choose a permutation
without fixed points, for instance a cycle in the finite case and a
partition into pairs followed by a swap on each pair in the infinite case.
The resulting bijection of $Y$ preserves openness in both directions
because $d$ does. Any fixed point of this lift therefore belongs to
a singleton fibre fixed by $d$. $\blacksquare$
