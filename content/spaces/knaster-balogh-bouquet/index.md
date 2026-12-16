---
name: Knaster–Kuratowski bouquet over Balogh’s Dowker space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.Balogh.Bouquet
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: the Knaster–Kuratowski bouquet over Balogh’s Dowker space
---
## Definition

Let $D$ be [Balogh’s Dowker space](../balogh-dowker/index.md). Take one copy of the [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) for each $x\in D$. Identify the apices to a single point. In each copy distinguish the same foot $b_0$ lying over an endpoint of a deleted Cantor interval, and identify the set of these feet with $D$.

Away from the apex and feet the copies have their usual open subspace topologies. A neighbourhood of the apex contains a ball of the same positive radius about the apex in every copy. A neighbourhood of the foot at $x$ contains the feet over some open neighbourhood $U$ of $x$ together with a common positive-radius collar about the foot in all copies over $U$. Here balls and collars use the Euclidean metric on the fan, and may be taken small enough to exclude the other distinguished point.

## Description

The common apex is a [dispersion point](has-dispersion-point.md). The bouquet is [Hausdorff](t2.md), [hereditarily normal](completely-normal.md), and [fails countable metacompactness](countably-metacompact.md).
