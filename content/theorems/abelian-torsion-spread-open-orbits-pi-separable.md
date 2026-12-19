---
name: Separability with open orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, countable-pi-character, open-orbits]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_periodic_open
lean_proof: "@TopologyByExample.OrbitRestrictions.separable_periodic_open X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md)
and [countable π-character](../properties/countable-pi-character.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[open orbits](../properties/open-orbits.md),
then $X$ is [separable](../properties/separable.md).

## Proof

One point from each orbit gives a discrete subspace since the orbits
are open. Thus there are at most countably many orbits, and the
[separability criterion](abelian-torsion-spread-countable-orbits-separable.md)
applies. $\blacksquare$
