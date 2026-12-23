---
name: Anticompact
aliases: []
cross_ids:
  pi-base: P000136
lean: TopologyByExample.AnticompactSpace X
lean_invariant: TopologyByExample.Homeomorph.anticompactSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.anticompactSpace_iff]
forms:
  adjective: anticompact
  predicate: is anticompact
  negation: is not anticompact
  plural: are anticompact
  plural_negation: are not anticompact
---
## Definition

A space $X$ is **anticompact** if every [compact](compact.md) subset of $X$ is
finite.

In particular every finite space is anticompact.

## Motivation

In an anticompact space the only compact subsets are the finite ones, which are compact in every space. A space that is both anticompact and [compact](compact.md) is therefore [finite](../theorems/anticompact-compact-implies-finite.md). Every [discrete](discrete.md) space is anticompact, and so is every [T₁ $P$-space](../theorems/p-space-t1-implies-anticompact.md). A T₁ anticompact space is [sequentially discrete](../theorems/anticompact-t1-implies-sequentially-discrete.md), so its convergent sequences are eventually constant, even though the space need not be discrete, as the [cocountable topology on the reals](../spaces/cocountable-reals/index.md) shows.
