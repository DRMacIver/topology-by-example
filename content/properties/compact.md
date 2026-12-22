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

Compactness is the topological analogue of finiteness, turning local conditions
into global ones: continuous real-valued functions on a nonempty compact space
attain their extrema, and continuous bijections from a compact space to a
[Hausdorff](t2.md) space are homeomorphisms. It sits at the top of the
hierarchy of covering properties, implying both
[paracompactness](../theorems/compact-implies-paracompact.md) and
[countable compactness](../theorems/compact-implies-countably-compact.md), and
it is preserved by arbitrary products (Tychonoff's theorem) and continuous
images. Canonical examples include the [Cantor set](../spaces/cantor-set/index.md)
and the [Stone–Čech compactification of $\mathbb{N}$](../spaces/stone-cech-naturals/index.md).

## Conventions

- Some authors additionally require a compact space to be Hausdorff, and call
  the property defined here "quasi-compact".
