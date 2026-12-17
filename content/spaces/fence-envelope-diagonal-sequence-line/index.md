---
name: Fence envelope of the diagonal sequence line
construction:
  operator: fence-envelope
  args: [diagonal-sequence-line]
lean:
  type: TopologyByExample.FenceEnvelope TopologyByExample.DiagonalSequenceLine
  module: TopologyByExample.Operators.FenceEnvelope
forms:
  subject: the fence envelope of the diagonal sequence line
---
## Definition

Let $X$ be the [diagonal sequence line](../diagonal-sequence-line/index.md).
Take its [fence envelope](../../operators/fence-envelope.md) $E(X)$, with
numbered columns indexed by $\mathbb N$ and a copy of $X$ at the limit.

## Description

Every continuous real function on $E(X)$ is constant. Its value on the
indiscrete column zero propagates along every label and then to the
limit column, giving [strong connectedness](../../theorems/fence-envelope-strongly-connected.md).

The diagonal sequence line has a base of
[compact open neighbourhoods](../diagonal-sequence-line/locally-compact.md).
They are closed because $X$ is
[submetrizable](../diagonal-sequence-line/submetrizable.md), hence Hausdorff.
It follows that the envelope is
[locally relatively compact](../../theorems/fence-envelope-locally-relatively-compact.md).
Yet its [closed limit column](../../theorems/fence-envelope-closed-subspace.md)
[fails countable metacompactness](../diagonal-sequence-line/countably-metacompact.md),
so the [envelope fails it too](../../theorems/fence-envelope-countably-metacompact.md).
