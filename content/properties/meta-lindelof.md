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

The meta-Lindelöf property asks for point-countable open refinements. It is implied by [metacompactness](../theorems/metacompact-implies-meta-lindelof.md), where the refinements are point-finite, and by being [para-Lindelöf](../theorems/para-lindelof-implies-meta-lindelof.md), where they are locally countable. In a [separable](../theorems/meta-lindelof-separable-implies-lindelof.md) space a point-countable open cover is countable apart from empty sets, so there the property gives the [Lindelöf](lindelof.md) property. With [countable compactness](../theorems/countably-compact-meta-lindelof-implies-compact.md) it gives compactness.
