---
name: 'Closed ordinal space $[0, \omega_2]$'
aliases: []
construction:
  operator: one-point-compactification
  args: [initial-ordinal-aleph-two]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Cardinal.aleph 2))
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the closed ordinal space $[0, \omega_2]$'
---
## Definition

Let $E$ be [the initial ordinal $\omega_2$](../initial-ordinal-aleph-two/index.md). The space is the [one-point compactification](../../operators/one-point-compactification.md)
of $E$. Equivalently, it is the set $E$ with a greatest element added, with its
[order topology](../../theorems/one-point-compactification-ordinal-space.md).

## Description

The space is a [compact](../../theorems/one-point-compactification-compact.md)
[ordinal space](../../theorems/one-point-compactification-ordinal-space.md). It has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), because the added point is the only point without a
neighbourhood of fewer than $\aleph_2$ points.
