---
property: completely-normal
value: false
status: lean
lean: TopologyByExample.SparseCube.Model.not_complete
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).not_complete'
---
In [difference coordinates](../results/coordinates.md) allow a
fixed nonzero value on one or two coordinates and zero elsewhere.
This is the space of [singletons and pairs](../../bounded-finite-subsets/values/pseudonormal.md)
of an uncountable set, with the topology of pointwise convergence
of indicators. It is not even pseudonormal. $\blacksquare$
