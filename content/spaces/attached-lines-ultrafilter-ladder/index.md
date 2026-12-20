---
name: Lines attached to countable ordinals with an ultrafilter on a ladder
construction:
  operator: attached-lines
  args: [ultrafilter-ladder]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines (TopologyByExample.CoveredLadder.Space true)
  module: TopologyByExample.Spaces.CoveredLadder
forms:
  subject: the space of lines attached to countable ordinals with an ultrafilter on a ladder
---
## Definition

Let $X$ be the space of countable ordinals with an
[ultrafilter on a ladder](../ultrafilter-ladder/index.md).
[Attach a real line](../../operators/attached-lines.md) to each
point of $X$, identifying the point with the origin of the line.
Test openness on $X$ and on every line.

## Description

Since $X$ is [compact](../ultrafilter-ladder/compact.md), attaching
lines gives a [$k_1$-space](../../theorems/attached-lines-k1-space.md).
It is [semiregular](../../theorems/attached-lines-semiregular.md).
Moreover $X$ has [closed retracts](../ultrafilter-ladder/closed-retracts.md)
and is [hyperconnected](../ultrafilter-ladder/hyperconnected.md),
hence [strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md).
Thus [retracts remain closed](../../theorems/attached-lines-closed-retracts.md)
after attaching lines. Compact generation would
[pass to $X$](../../theorems/attached-lines-k2-space-reflection.md),
where it [fails](../ultrafilter-ladder/k2-space.md).
