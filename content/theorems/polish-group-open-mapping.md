---
name: Open mapping theorem for Polish groups
kind: general
status: lean
lean: TopologyByExample.PolishGroup.isOpenMap_of_surjective
concerns:
  properties: [polish, admits-topological-group-structure, metrizable, baire]
---
## Statement

Every continuous surjective homomorphism $f:G\to H$ from a
[Polish](../properties/polish.md) topological group onto a
[metrizable](../properties/metrizable.md) [Baire](../properties/baire.md)
topological group is open.

## Proof

Let $G$ act on $H$ by $g\cdot x=f(g)x$. This action is continuous.
It is transitive since any preimage of $yx^{-1}$ sends $x$ to $y$.
By [Effros's theorem](effros-open-orbit-map.md) the orbit map at the
identity is open. This map is $f$. $\blacksquare$
