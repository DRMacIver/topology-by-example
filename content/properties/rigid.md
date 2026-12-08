---
name: Rigid
aliases: [topologically rigid]
role: secondary
lean: TopologyByExample.RigidSpace X
lean_invariant: TopologyByExample.Homeomorph.rigidSpace_iff
forms:
  adjective: rigid
  predicate: is rigid
  negation: is not rigid
  plural: are rigid
  plural_negation: are not rigid
---
## Definition

A space $X$ is **rigid** if the identity map $\mathrm{id}_X : X \to X$ is the
only homeomorphism from $X$ onto itself.

In particular, the empty space and every one-point space are rigid, whereas no
[homogeneous](homogeneous.md) space with at least two points is rigid.
