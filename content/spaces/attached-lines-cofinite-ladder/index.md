---
name: Lines attached to countable ordinals with a universally convergent ladder
construction:
  operator: attached-lines
  args: [cofinite-ladder]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines (TopologyByExample.CoveredLadder.Space false)
  module: TopologyByExample.Spaces.CoveredLadder
forms:
  subject: the space of lines attached to countable ordinals with a universally convergent ladder
---
## Definition

Let $X$ be the space of countable ordinals with a
[universally convergent ladder](../cofinite-ladder/index.md).
[Attach a real line](../../operators/attached-lines.md) to each
point of $X$. A set is open when its trace on the zero section
is open in $X$ and its trace on each line is open in $\mathbb R$.

## Description

The [compact](../cofinite-ladder/compact.md) zero section is
[hyperconnected](../cofinite-ladder/hyperconnected.md) and hence
[strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md).
Attaching lines preserves its
[closed retracts](../cofinite-ladder/closed-retracts.md) by the
[transfer for strongly connected spaces](../../theorems/attached-lines-closed-retracts.md).
This gives a [semiregular](../../theorems/attached-lines-semiregular.md)
[$k_1$-space](../../theorems/attached-lines-k1-space.md).
The $k_3$ property would
[pass to the zero section](../../theorems/attached-lines-k3-space-reflection.md),
where it [fails](../cofinite-ladder/k3-space.md).
