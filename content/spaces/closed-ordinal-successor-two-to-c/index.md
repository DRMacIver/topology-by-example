---
name: 'Closed initial ordinal of $(2^{\mathfrak c})^+$'
aliases: []
construction:
  operator: one-point-compactification
  args: [initial-ordinal-successor-two-to-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum)))
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the closed initial ordinal of $(2^{\mathfrak c})^+$'
---
## Definition

Let $E$ be [the initial ordinal of $(2^{\mathfrak c})^+$](../initial-ordinal-successor-two-to-c/index.md). The space is the [one-point compactification](../../operators/one-point-compactification.md)
of $E$. Equivalently, it is the set $E$ with a greatest element added, with its
[order topology](../../theorems/one-point-compactification-ordinal-space.md).

## Description

The space is a [compact](../../theorems/one-point-compactification-compact.md)
[ordinal space](../../theorems/one-point-compactification-ordinal-space.md). It has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), because the added point is the only point without a
neighbourhood of fewer than $(2^{\mathfrak c})^+$ points.
