---
name: Finite
aliases: []
role: secondary
cross_ids:
  pi-base: P000078
lean: Finite X
lean_invariant: TopologyByExample.Homeomorph.finite_iff
forms:
  adjective: finite
  predicate: is finite
  negation: is not finite
  plural: are finite
  plural_negation: are not finite
---
## Definition

A space $X$ is **finite** if its underlying set is finite.

## Motivation

A finite space is the same thing as a finite preordered set, because every finite space is [Alexandrov](../theorems/finite-implies-alexandrov.md). Its covering properties are trivial, since it has [only finitely many open sets](../theorems/finite-implies-finitely-many-open-sets.md), and a finite [T₁](t1.md) space is [discrete](discrete.md). Without separation axioms finite spaces are varied, and many combinations of weak separation and connectedness properties are already realised by spaces with a few points, such as the [Sierpiński space](../spaces/sierpinski-space/index.md).
