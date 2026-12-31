---
name: 'Torsion on sequential countably compact Baire spaces with open orbits'
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, countably-compact, baire, t2, sequential]
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.torsion
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.torsion X t h1 h2 h6 (.inr ⟨h3, h4, h5⟩)"
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md),
[Baire](../properties/baire.md) and [Hausdorff](../properties/t2.md),
with [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [sequential](../properties/sequential.md), then its
[homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md).

## Proof

[Every homeomorphism squares to the identity](open-abelian-orbits-sequential-involutions.md),
so every element has finite order.
$\blacksquare$
