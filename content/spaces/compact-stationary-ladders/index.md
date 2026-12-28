---
name: One-point compactification of the maximal increasing ladder space
construction:
  operator: one-point-compactification
  args: [stationary-ladders]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.StationaryLadders.Ground
  module: TopologyByExample.Spaces.StationaryLadders
forms:
  subject: the one-point compactification of the maximal increasing ladder space
---
## Definition

Take the [one-point compactification](../../operators/one-point-compactification.md)
of the [maximal increasing ladder space](../stationary-ladders/index.md).
A neighbourhood base at the extra point consists of complements of
compact closed subsets of the ladder space.

## Description

This [compact](../../theorems/one-point-compactification-compact.md)
[Hausdorff](../../theorems/one-point-compactification-t2.md) space
has [finite Cantor–Bendixson rank](../../theorems/one-point-compactification-finite-cantor-bendixson-rank.md)
and is therefore [weakly $\sigma$-discrete](../../theorems/finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md).
It [fails the $\Delta$ property](../../theorems/one-point-compactification-delta-set-space.md),
since the ladder space [fails countable metacompactness](../stationary-ladders/countably-metacompact.md)
and [every $\Delta$-space is countably metacompact](../../theorems/delta-set-space-implies-countably-metacompact.md).

The ladder space is [countably pracompact](../stationary-ladders/countably-pracompact.md)
and is noncompact, since every compact space is countably metacompact.
Hence the compactification
[fails to be Fréchet–Urysohn](../../theorems/one-point-compactification-countably-pracompact-frechet-urysohn.md).
