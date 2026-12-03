---
name: Compact
aliases: [quasi-compact]
cross_ids:
  steen-seebach: compact
  pi-base: P000016
  mathlib: CompactSpace
lean: CompactSpace X
lean_invariant: TopologyByExample.Homeomorph.compactSpace_iff
definition_note:
  note: >-
    The prose defines compactness by open covers; the formal definition says that every proper
    filter has a cluster point. They agree: isCompact_univ_iff identifies CompactSpace X with
    IsCompact univ, and isCompact_iff_finite_subcover shows that this is the finite subcover
    property.
  lean: [isCompact_univ_iff, isCompact_iff_finite_subcover]
references:
  - {source: engelking, locator: "Section 3.1", note: "includes the Hausdorff property in the definition of a compact space"}
forms:
  adjective: compact
  predicate: is compact
  negation: is not compact
  plural: are compact
  plural_negation: are not compact
---
## Definition

A space $X$ is **compact** if every open cover of $X$ has a finite subcover.

A family of subsets of $X$ has the *finite intersection property* if every
finite subfamily has nonempty intersection, with the intersection of the empty
subfamily taken to be $X$. Equivalently, every family of closed subsets of $X$
with the finite intersection property has nonempty intersection: the
complements of a family of closed sets with empty intersection form an open
cover, and a finite subcover corresponds to a finite subfamily with empty
intersection.

## Conventions

- Some authors additionally require a compact space to be Hausdorff, and call
  the property defined here "quasi-compact".
