---
name: Rigid square
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.RigidSquare.nontrivial"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidSquare.nontrivial
lean:
  type: TopologyByExample.RigidSquare
  module: TopologyByExample.Spaces.RigidAttachments
forms:
  subject: the rigid square
---
## Definition

Take the unit square $[0, 1]^2$ and attach pairwise disjoint, shrinking rigid dendrite subtrees (extracted from the [rigid dendrite](../rigid-dendrite/index.md)) at a countable dense sequence of points of $[0, 1]^2$, as a closed subspace of $[0, 1]^2 \times [0, 1]^{\mathbb{N}}$. The points of this sequence have coordinates strictly between $0$ and $1$.

## Description

This [compact](compact.md), [metrizable](metrizable.md), [contractible](contractible.md), [locally connected](locally-connected.md) space has the [fixed-point property](fixed-point-property.md), is [finite-dimensional](finite-dimensional.md) of covering dimension exceeding $1$, and is [rigid](rigid.md).
