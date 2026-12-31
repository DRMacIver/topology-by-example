---
name: Separability for commuting periodic homeomorphisms with open orbits in Baire spaces
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-pi-character, baire, open-orbits, countable-chain-condition]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.periodic_baire_open
---
## Statement

Suppose a [Baire space](../properties/baire.md) of
[countable π-character](../properties/countable-pi-character.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).
If its homeomorphism group is [abelian](../properties/abelian-homeomorphism-group.md)
and [torsion](../properties/torsion-homeomorphism-group.md) with
[open orbits](../properties/open-orbits.md), then the space is
[separable](../properties/separable.md).

## Proof

The orbits are disjoint nonempty open sets. The countable chain
condition makes their number at most countable.
Apply the [criterion using returns to a local π-base](baire-periodic-countable-separable.md). $\blacksquare$
