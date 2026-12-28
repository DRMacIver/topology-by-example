---
name: Closed extension of the incidence space of six sequences
construction:
  operator: closed-extension
  args: [incidence-cycles]
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.IncidenceCycles.Space
  module: TopologyByExample.Spaces.ClosedIncidenceCycles
forms:
  subject: the closed extension of the incidence space of six sequences
---
## Definition

Let $X$ be the [incidence space of six sequences](../incidence-cycles/index.md).
Adjoin a point $p$ to form the [closed extension](../../operators/closed-extension.md)
$X^+$. Its nonempty open sets have the form $U\cup\{p\}$ for $U$ open
in $X$, including $U=\varnothing$.

## Description

The extension still has [only countably many continuous self-maps](countable-endomorphisms.md).
It is [infinite](../../theorems/closed-extension-finite.md) and has a
[generic point](../../theorems/closed-extension-has-generic-point.md),
so it [fails the $\Delta$ property](../../theorems/delta-set-space-generic-point-imply-finite.md).
