---
name: Separable
aliases: []
cross_ids:
  steen-seebach: separable
  pi-base: P000026
  mathlib: TopologicalSpace.SeparableSpace
lean: TopologicalSpace.SeparableSpace X
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition; \"countable\" includes finite"}
---
## Definition

A space $X$ is **separable** if it has a countable dense subset: a countable
$D \subseteq X$ whose closure is $X$, equivalently one that meets every nonempty
open set. "Countable" includes finite, so in particular the empty space is
separable.
