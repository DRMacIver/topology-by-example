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

## Motivation

A rigid space has no autohomeomorphism except the identity, the opposite extreme from a [homogeneous](homogeneous.md) space. A space that is both [has at most one point](../theorems/homogeneous-rigid-implies-subsingleton.md). Rigidity is the strongest restriction on the homeomorphism group, and implies that it is [finite](../theorems/rigid-implies-finite-homeomorphism-group.md) and [abelian](../theorems/rigid-implies-abelian-homeomorphism-group.md). The [Sierpiński space](../spaces/sierpinski-space/index.md) is rigid. There are also large connected examples, such as a [rigid dendrite](../spaces/rigid-dendrite/index.md).
