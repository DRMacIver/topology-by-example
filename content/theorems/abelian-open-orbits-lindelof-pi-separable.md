---
name: Separability of Lindelöf spaces with open orbits and commuting homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, countable-pi-character, open-orbits, lindelof]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_open
lean_proof: "@TopologyByExample.OrbitRestrictions.separable_open X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [Lindelöf](../properties/lindelof.md) with
[countable π-character](../properties/countable-pi-character.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and its [orbits are open](../properties/open-orbits.md),
then $X$ is [separable](../properties/separable.md).

## Proof

The orbits form a disjoint open cover, so there are at most countably
many of them. Every union of orbits has open complement, hence is closed
and therefore Lindelöf. The
[separability criterion for countably many orbits](abelian-countable-orbits-invariant-opens-separable.md)
now applies. $\blacksquare$
