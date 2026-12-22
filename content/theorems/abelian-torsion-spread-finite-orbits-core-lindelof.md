---
name: Lindelöfness of core compact spaces with finitely many orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, finitely-many-orbits, core-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_core_finite
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_core_finite X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [core compact](../properties/core-compact.md) with
[countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

Every point has a neighbourhood way below $X$, so every open cover of
$X$ has a finite subfamily covering that neighbourhood.
Apply the [neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md).
$\blacksquare$
