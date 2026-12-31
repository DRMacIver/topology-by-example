---
name: Separability for commuting periodic homeomorphisms with finitely many orbits in Baire spaces
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-pi-character, baire, finitely-many-orbits, countable-chain-condition]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.periodic_baire_finite
---
## Statement

Suppose a [Baire space](../properties/baire.md) of
[countable π-character](../properties/countable-pi-character.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).
If its homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md), then the space is
[separable](../properties/separable.md).

## Proof

Finitely many orbits are in particular countably many.
Apply the [criterion using returns to a local π-base](baire-periodic-countable-separable.md). $\blacksquare$
