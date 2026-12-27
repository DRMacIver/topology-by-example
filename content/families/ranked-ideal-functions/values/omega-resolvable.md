---
property: omega-resolvable
value: true
status: lean
lean: TopologyByExample.SparseCube.Model.omega_resolvable
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).omega_resolvable'
---
Partition the natural numbers into countably many infinite sets.
For each part take all functions with finite support size in that
part, using [difference coordinates](../results/coordinates.md).
These classes are disjoint. Each meets every nonempty basic cylinder,
since one may fill out the support to any sufficiently large finite
size on fresh coordinates. $\blacksquare$
