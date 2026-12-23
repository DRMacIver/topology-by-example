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

## Motivation

Compactness is the topological form of finiteness, and turns local information into global information: a locally bounded real function on a compact space is bounded, for instance. It is [preserved by continuous images](../theorems/continuous-image-compact.md) and by [arbitrary products](../theorems/tychonoff.md). In [Hausdorff](t2.md) spaces it gives strong separation, since every [compact Hausdorff space is normal](../theorems/compact-t2-implies-normal.md). It implies many weaker covering properties, among them [paracompactness](../theorems/compact-implies-paracompact.md), [countable compactness](../theorems/compact-implies-countably-compact.md) and [σ-compactness](../theorems/compact-implies-sigma-compact.md).

## Conventions

- Some authors additionally require a compact space to be Hausdorff, and call
  the property defined here "quasi-compact".
