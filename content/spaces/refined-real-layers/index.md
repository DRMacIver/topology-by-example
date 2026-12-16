---
name: Real layers with finite deletions
construction:
  operator: cofinite-refinement
  args: [real-layered-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨⟨⟨0, 0⟩⟩⟩"}
lean:
  type: TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.RealLayeredSpace.X
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
forms:
  subject: the real layered space with finite deletions
---
## Definition

Apply the [cofinite refinement](../../operators/cofinite-refinement.md)
to the [real layered space](../real-layered-space/index.md).
A basic neighbourhood of $x$ consists of the points above or equal to
$x$, with finitely many points other than $x$ removed.

## Description

The refined space is T₁, yet the original order can still be recovered
from its open sets. In particular, the homeomorphisms are still precisely
the [translations](uniquely-homogeneous.md). As the amount of upward
translation within each level tends to infinity, the translations converge
to the identity in the compact-open topology. Their
[inverses fail to do so](compact-open-homeo-group.md).
