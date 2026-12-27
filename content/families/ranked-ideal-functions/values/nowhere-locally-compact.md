---
property: nowhere-locally-compact
value: true
status: lean
lean: TopologyByExample.SparseCube.Model.nowhere
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).nowhere'
---
A compact set has closed image in the full product of
[difference coordinates](../results/coordinates.md). If it had
interior, its image would contain all finite-support tuples in some
nonempty cylinder. Their closure contains a tuple nonzero on every
coordinate outside the finite set of restrictions, contradicting
countable support. $\blacksquare$
