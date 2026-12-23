---
name: Strongly paracompact
role: secondary
cross_ids:
  pi-base: P000145
lean: TopologyByExample.StronglyParacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.strong_iff
forms:
  adjective: strongly paracompact
  predicate: is strongly paracompact
  negation: is not strongly paracompact
  plural: are strongly paracompact
  plural_negation: are not strongly paracompact
---
## Definition

Every open cover of $X$ has a star-finite open refinement, meaning that each member of the refinement meets only finitely many members of the refinement.

## Motivation

Strong paracompactness strengthens [paracompactness](paracompact.md) by replacing local finiteness with the requirement that every member of the refinement meets only finitely many others. Every [regular](regular.md) [Lindelöf](lindelof.md) space is strongly paracompact, and every strongly paracompact space is paracompact. The property is particularly well behaved in dimension theory, where it allows one to decompose covers into countable unions of pairwise disjoint open families.
