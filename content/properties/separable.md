---
name: Separable
aliases: []
cross_ids:
  steen-seebach: separable
  pi-base: P000026
  mathlib: TopologicalSpace.SeparableSpace
lean: TopologicalSpace.SeparableSpace X
---
## Definition

A space $X$ is **separable** if it has a countable dense subset: a countable
$D \subseteq X$ whose closure is $X$, equivalently one that meets every nonempty
open set. "Countable" includes finite, so in particular the empty space is
separable.

## Conventions

- Mathlib's class `TopologicalSpace.SeparableSpace` is this notion. Do not
  confuse it with the set predicate `TopologicalSpace.IsSeparable`, for which
  the countable set need not lie inside the set.
- *Counterexamples in Topology* and π-Base use the same definition; the book
  says explicitly that "countable" includes finite.
