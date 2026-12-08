---
name: Rigid countable real power
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidRealPower.nontrivial
lean:
  type: TopologyByExample.RigidRealPower
  module: TopologyByExample.Spaces.RigidAttachments
forms:
  subject: the rigid countable real power
---
## Definition

Take the [countable power of the real line](../real-power/index.md) $\mathbb{R}^{\mathbb{N}}$ and attach pairwise disjoint, shrinking rigid dendrite subtrees at a countable dense sequence of points, as a closed subspace of $\mathbb{R}^{\mathbb{N}} \times [0, 1]^{\mathbb{N}}$.

## Description

This non-compact, non-$\sigma$-compact, [completely metrizable](completely-metrizable.md), [separable](separable.md), [contractible](contractible.md), [locally connected](locally-connected.md) space fails the [fixed-point property](fixed-point-property.md), is not [weakly infinite-dimensional](weakly-infinite-dimensional.md), and is [rigid](rigid.md).
