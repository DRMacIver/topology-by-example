---
name: Separability from Lindelöf unions of orbits
kind: general
concerns:
  properties: [abelian-homeomorphism-group, countable-pi-character, finitely-many-orbits, lindelof, separable]
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_of_invariant
---
## Statement

Let $X$ have [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [countable π-character](../properties/countable-pi-character.md).
If there are at most countably many orbits and every open union of
orbits is [Lindelöf](../properties/lindelof.md), then $X$ is
[separable](../properties/separable.md).

## Proof

Fix a nonempty open set $B$ and a point $p\in B$. We first find
countably many points meeting every translate of $B$. The preimages
$t^{-1}[B]$ under all homeomorphisms $t$ of $X$ cover the union of
the orbits that meet $B$. This union is open, so countably many
preimages suffice. Retain the points $t(p)$ for the corresponding
homeomorphisms $t$.

For any homeomorphism $g$, the point $g^{-1}(p)$ lies in one of the
selected preimages $t^{-1}[B]$. By commutativity,
$$
g^{-1}(t(p))=t(g^{-1}(p))\in B,
$$
so $t(p)\in g[B]$.

Choose a countable local π-base at one point of each orbit. Every
nonempty open set contains a translate of one of these basic sets.
Indeed, pull it back by a homeomorphism taking an orbit representative
into it, then apply the local π-base property. Taking the union of
the countably many sets of retained points therefore gives a countable
dense set. $\blacksquare$
