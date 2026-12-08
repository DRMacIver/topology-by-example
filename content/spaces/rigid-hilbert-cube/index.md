---
name: Rigid Hilbert cube
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidHilbertCube.nontrivial
lean:
  type: TopologyByExample.RigidHilbertCube
  module: TopologyByExample.Spaces.RigidAttachments
forms:
  subject: the rigid Hilbert cube
---
## Definition

Take the [Hilbert cube](../hilbert-cube/index.md) $[0, 1]^{\mathbb{N}}$ and attach pairwise disjoint, shrinking rigid dendrite subtrees at a countable dense sequence of points, as a closed subspace of $[0, 1]^{\mathbb{N}} \times [0, 1]^{\mathbb{N}}$.

## Description

This [compact](compact.md), [metrizable](metrizable.md), [contractible](contractible.md), [locally connected](locally-connected.md) space has the [fixed-point property](fixed-point-property.md), is not [weakly infinite-dimensional](weakly-infinite-dimensional.md), and is [rigid](rigid.md).
