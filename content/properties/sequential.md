---
name: Sequential
aliases: []
role: secondary
cross_ids:
  pi-base: P000079
lean: SequentialSpace X
lean_invariant: TopologyByExample.Homeomorph.sequentialSpace_iff
forms:
  adjective: sequential
  predicate: is sequential
  negation: is not sequential
  plural: are sequential
  plural_negation: are not sequential
---
## Definition

A space $X$ is **sequential** if every *sequentially closed* subset of $X$ is
closed. A set $A$ is sequentially closed if it contains every limit of every
convergent sequence of points of $A$.
