---
name: Separability with countably many orbits under commuting periodic homeomorphisms
kind: general
concerns:
  properties: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, countable-pi-character, separable]
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_periodic
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md)
and [countable π-character](../properties/countable-pi-character.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with at most
countably many orbits, then $X$ is [separable](../properties/separable.md).

## Proof

Choose a countable local π-base at one representative of each orbit.
Every nonempty open set contains a translate of one of the chosen
basic sets. Indeed, pull the open set back by a homeomorphism taking
a representative into it, and use the local π-base there.

For each chosen basic set $B$, take $p\in B$ and countably many
homeomorphisms $t$ for which the sets $t^{-1}[B]$
[cover the orbit of $p$](abelian-torsion-spread-orbit-cover.md).
The points $t(p)$ meet every translate $g[B]$. For some such $t$
we have $g^{-1}(p)\in t^{-1}[B]$, so
$g^{-1}(t(p))=t(g^{-1}(p))\in B$.
Collecting these points over all the chosen basic sets gives a
countable dense set. $\blacksquare$
