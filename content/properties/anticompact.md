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

Anticompactness is the extreme opposite of [compactness](compact.md): a space is anticompact when it contains no infinite compact subsets at all. Every [discrete](discrete.md) space and every Hausdorff [P-space](p-space.md) is anticompact, and in any [$T_1$](t1.md) anticompact space there are no nontrivial convergent sequences. Because compactness is trivialised, anticompact spaces are useful for testing how much of a topological theorem genuinely depends on infinite compact sets rather than on discreteness.
