---
name: Separability with finitely many orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, countable-pi-character, finitely-many-orbits]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_periodic_finite
lean_proof: "@TopologyByExample.OrbitRestrictions.separable_periodic_finite X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md)
and [countable π-character](../properties/countable-pi-character.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [separable](../properties/separable.md).

## Proof

The [separability criterion](abelian-torsion-spread-countable-orbits-separable.md)
allows even countably many orbits. $\blacksquare$
