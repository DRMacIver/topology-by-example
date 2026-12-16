---
name: 'Almost discrete spaces are ultraparacompact'
kind: implication
hypotheses: [almost-discrete]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.ultraparacompact
cross_ids:
  pi-base: [T000574]
---
## Statement

Every almost discrete space is ultraparacompact.

## Proof

Choose a member of the given open cover containing the unique
nonisolated point. Keep this member and add the singletons of all points
outside it. These open sets form a disjoint refinement covering the space. $\blacksquare$
