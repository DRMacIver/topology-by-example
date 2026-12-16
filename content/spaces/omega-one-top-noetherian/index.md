---
name: Countable ordinals with an upper-ray endpoint
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOneTopNoetherian
  module: TopologyByExample.Spaces.DomainTheory.Bundle04
forms:
  subject: the space of countable ordinals with an upper-ray endpoint
---
## Definition

On $[0,\omega_1]$ take as nonempty open sets the rays
$[\alpha,\omega_1]$ for countable ordinals $\alpha$. Equivalently,
the open sets are the upper sets other than $\{\omega_1\}$. The ray
starting at $0$ is the whole space. Intersections of two rays start
at the larger index, and the union of any nonempty family of rays
starts at its least index.

## Description

The space is [Noetherian](noetherian.md),
[hereditarily connected](hereditarily-connected.md) and
[rigid](rigid.md). The endpoint is responsible for the failure
of [countable tightness](countable-tightness.md) and of
[compact generation](k2-space.md).
