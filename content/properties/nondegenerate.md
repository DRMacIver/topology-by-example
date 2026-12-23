---
name: Nondegenerate
aliases: [nontrivial]
role: secondary
lean: Nontrivial X
lean_invariant: TopologyByExample.Homeomorph.nontrivial_iff
forms:
  adjective: nondegenerate
  predicate: is nondegenerate
  negation: is degenerate
  plural: are nondegenerate
  plural_negation: are degenerate
---
## Definition

A space $X$ is **nondegenerate** if it contains at least two distinct points. Equivalently, $X$ does not [have at most one point](subsingleton.md).

## Motivation

A space with at most one point satisfies many conditions for lack of distinct points to test. This hypothesis excludes such spaces, and is the negation of being a [subsingleton](../theorems/nondegenerate-implies-not-subsingleton.md). It turns statements of the form "the space has at most one point" into contradictions. For example, a [hyperconnected Hausdorff space](../theorems/hyperconnected-t2-implies-subsingleton.md) has at most one point, and so has a [homogeneous rigid space](../theorems/homogeneous-rigid-implies-subsingleton.md), so no nondegenerate space has either pair of properties.
