---
name: 'The one-point vector space'
kind: implication
hypotheses: [subsingleton, ~empty-space-property]
conclusion: real-tvs-topology
status: lean
lean: TopologyByExample.RealVectorTopologySpace.of_singleton
cross_ids:
  pi-base: [T000882]
---
## Statement

Every nonempty space with at most one point admits a real topological vector space structure.

## Proof

Identify its unique point with the zero vector of the zero-dimensional real vector space.
$\blacksquare$
