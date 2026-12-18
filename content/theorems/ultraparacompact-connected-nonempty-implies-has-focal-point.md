---
name: Nonempty connected ultraparacompact spaces have a focal point
kind: implication
hypotheses: [ultraparacompact, connected, ~empty-space-property]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.HasFocalPoint.of_ultraparacompact_connected
cross_ids:
  pi-base: [T000556]
---
## Statement

Every nonempty connected ultraparacompact space has a focal point.

## Proof

If no point is focal, the proper open sets cover the space. Take a
disjoint open refinement and choose a nonempty member. Its complement
is the union of the other members, so the chosen member is clopen and hence the
whole space. This contradicts its containment in a proper open set. $\blacksquare$
