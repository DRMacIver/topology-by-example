---
name: Compact Boolean homeomorphism space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.CompactBooleanHomeoSpace.Point
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle06
forms:
  subject: the compact Boolean homeomorphism space
---
## Definition

The one-point compactification of the disjoint union $\bigsqcup_{n \in \mathbb{N}} (R_n \sqcup R_n)$, where $(R_n)_{n \in \mathbb{N}}$ is the pairwise non-homeomorphic family of compact connected rigid dendrite subtrees.

## Description

Every homeomorphism fixes the point at infinity (the unique singleton connected component) and permutes each pair $R_n \sqcup R_n$ identically on each rigid copy. Thus the space is [compact](compact.md) and [Hausdorff](t2.md), with an [uncountable](countable-homeomorphism-group.md), [abelian](abelian-homeomorphism-group.md), [torsion](torsion-homeomorphism-group.md) homeomorphism group isomorphic to $(\mathbb{Z}/2\mathbb{Z})^{\mathbb{N}}$.
