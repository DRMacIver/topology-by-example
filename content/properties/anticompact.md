---
name: Anticompact
aliases: []
role: secondary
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
