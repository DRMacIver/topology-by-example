---
name: F-space
aliases: []
role: secondary
cross_ids:
  pi-base: P000249
lean: TopologyByExample.FSpace X
lean_invariant: TopologyByExample.Homeomorph.fSpace_iff
forms:
  adjective: an F-space
  predicate: is an F-space
  negation: is not an F-space
  plural: are F-spaces
  plural_negation: are not F-spaces
---
## Definition

A *cozero set* of a space $X$ is a set of the form $\{x \in X : f(x) \ne 0\}$
for a continuous function $f : X \to \mathbb{R}$. A space $X$ is an **F-space**
if any two disjoint cozero sets of $X$ have disjoint closures.

## Conventions

- Some authors also require an F-space to be
  [completely regular](completely-regular.md) and [T₁](t1.md); for
  [compact](compact.md) [Hausdorff](t2.md) spaces the two definitions coincide.
