---
name: Hyperconnected shrinking spaces are ultraparacompact
kind: implication
hypotheses: [shrinking, hyperconnected]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.HasFocalPoint.ultra_of_shrinking_hyperconnected
cross_ids:
  pi-base: [T000550]
---
## Statement

Every hyperconnected shrinking space is ultraparacompact.

## Proof

The empty space admits the empty refinement of every cover. Otherwise
shrink an arbitrary open cover. Some member of the shrinking is
nonempty and hence dense by hyperconnectedness. Its closure lies in
the corresponding original member, so the latter is the whole space
and by itself gives a disjoint open refinement. $\blacksquare$
