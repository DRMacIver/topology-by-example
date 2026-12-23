---
name: Meta-Lindelöf
role: secondary
cross_ids:
  pi-base: P000083
lean: TopologyByExample.MetaLindelofSpace X
lean_invariant: TopologyByExample.Homeomorph.metaL_iff
forms:
  adjective: meta-Lindelöf
  predicate: is meta-Lindelöf
  negation: is not meta-Lindelöf
  plural: are meta-Lindelöf
  plural_negation: are not meta-Lindelöf
---
## Definition

Every open cover of $X$ has a point-countable open refinement, meaning that each point belongs to at most countably many members of the refinement.

## Motivation

The meta-Lindelöf property is the point-countable analogue of [metacompactness](metacompact.md), relaxing point-finite refinements to point-countable ones. It is implied by both metacompactness and [para-Lindelöfness](para-lindelof.md), as well as by the Lindelöf property, and sits near the weak end of the covering-property hierarchy. It is useful in metrization and cardinal-function theory because point-countable open covers still retain enough control to interact well with separability and countable chain conditions.
