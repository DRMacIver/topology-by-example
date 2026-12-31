---
name: Punctured rational cofinite mapping torus
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteTorus.Punctured
  module: TopologyByExample.Spaces.CofiniteTorus.Example
forms:
  subject: the punctured rational cofinite mapping torus
---
## Definition

In the [rational cofinite mapping torus](../cofinite-torus/index.md)
delete the vertex $v_0$, the common image of $(0,a)$ and $(0,b)$.
Give the remaining set its subspace topology. In particular, all
points $q(0,n)$ for $n\in\mathbb N$ remain.

## Description

The puncture leaves a [countable](countable.md),
[second countable](second-countable.md), [$T_1$](t1.md),
[strongly connected](strongly-connected.md) space that is
[nowhere locally compact](nowhere-locally-compact.md).
Every continuous Hausdorff-valued map on it
[extends uniquely](../../theorems/cofinite-mapping-torus-deletions.md)
to the whole torus.

The punctured space is [not countably paracompact](countably-paracompact.md).
Any neighbourhood of a surviving point over zero has closure
containing whole vertical sections over nearby nonzero labels.
This prevents a locally finite open refinement of a countable
cover that approaches the missing vertex.
