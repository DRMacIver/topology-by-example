---
name: 'Contractible neighbourhoods in real vector spaces'
kind: implication
hypotheses: [real-tvs-topology]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.RealVectorTopologySpace.local_contractible
cross_ids:
  pi-base: [T000880]
---
## Statement

Every real topological vector space is locally contractible.

## Proof

The origin has a basis of open balanced neighbourhoods. Each such
neighbourhood contains every segment from the origin to one of its
points, so scalar multiplication contracts it to the origin.
Translations give the same conclusion at every point.
$\blacksquare$
