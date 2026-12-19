---
name: Countable neighbourhoods and finitely many orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, finitely-many-orbits, locally-countable]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_countable_finite
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_countable_finite X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md)
with [countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

For each point of a countable neighbourhood, choose one member of the
given open cover containing it. This verifies the
[neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md).
$\blacksquare$
