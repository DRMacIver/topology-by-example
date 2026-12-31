---
name: 'Torsion in the homeomorphism group of a Čech-complete space with open orbits'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits]
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.torsion_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.torsion_of_cech X t h1 h2 h3"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then the [homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md).

## Proof

Every homeomorphism has order dividing two by the
[involution theorem](cech-complete-open-orbits-involutions.md).
$\blacksquare$
