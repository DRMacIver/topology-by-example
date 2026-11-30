---
name: Separable
aliases: []
cross_ids:
  steen-seebach: separable
  pi-base: P000026
  mathlib: TopologicalSpace.SeparableSpace
lean: TopologicalSpace.SeparableSpace X
lean_invariant: TopologyByExample.Homeomorph.separableSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition; \"countable\" includes finite"}
forms:
  adjective: separable
  predicate: is separable
  negation: is not separable
  plural: are separable
  plural_negation: are not separable
---
## Definition

A space $X$ is **separable** if it has a countable dense subset: a countable
$D \subseteq X$ whose closure is $X$. Equivalently, $X$ has a countable subset
meeting every nonempty open set, since a point lies in $\overline{D}$ exactly
when each of its open neighbourhoods meets $D$. Countable sets include finite ones, so in particular the empty space
is separable.
