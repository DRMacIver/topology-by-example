---
name: 'A compatible group on a Čech-complete homogeneous space with commuting homeomorphisms'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, homogeneous]
conditions: [nonempty]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.admits_of_cech
---
## Statement

Every nonempty [Čech-complete](../properties/cech-complete.md)
[homogeneous](../properties/homogeneous.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Use [evaluation at one point](abelian-homeomorphisms-separate-multiplication.md)
to give the space a group structure with separately continuous
multiplication. [Čech completeness](cech-complete-semitopological-continuity.md)
makes this a topological group.
$\blacksquare$
