---
name: Nonempty ultraconnected shrinking spaces have a focal point
kind: implication
hypotheses: [ultraconnected, shrinking, ~empty-space-property]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.HasFocalPoint.of_ultraconnected_shrinking
cross_ids:
  pi-base: [T000622]
---
## Statement

Every nonempty ultraconnected shrinking space has a focal point.

## Proof

Suppose the proper open sets cover the space. Shrink this cover and
choose a nonempty member of the shrinking. Its closure and the
complement of the corresponding original member are disjoint
nonempty closed sets, contradicting ultraconnectedness. Thus some
point belongs to no proper open set, making it focal. $\blacksquare$
