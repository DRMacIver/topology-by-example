---
name: 'Closed initial ordinal of $\mathfrak c$'
aliases: []
construction:
  operator: one-point-compactification
  args: [initial-ordinal-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal Cardinal.continuum)
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the closed initial ordinal of $\mathfrak c$'
---
## Definition

Let $E$ be [the initial ordinal of $\mathfrak c$](../initial-ordinal-continuum/index.md). The space is the [one-point compactification](../../operators/one-point-compactification.md)
of $E$. Equivalently, it is the set $E$ with a greatest element added, with its
[order topology](../../theorems/one-point-compactification-ordinal-space.md).

## Description

The space is a [compact](../../theorems/one-point-compactification-compact.md)
[ordinal space](../../theorems/one-point-compactification-ordinal-space.md). It has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), because the added point is the only point without a
neighbourhood of fewer than $\mathfrak c$ points.
