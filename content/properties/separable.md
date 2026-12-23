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

## Motivation

A separable space is approximated by a countable subset, so a continuous function into a Hausdorff space is determined by countably many of its values. Every [second countable](../theorems/second-countable-implies-separable.md) space is separable, and every separable space satisfies the [countable chain condition](../theorems/separable-implies-countable-chain-condition.md). For [metrizable](../theorems/separable-metrizable-implies-second-countable.md) spaces separability is equivalent to second countability. It is not inherited by all subspaces: the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is separable but has an uncountable discrete subspace.
