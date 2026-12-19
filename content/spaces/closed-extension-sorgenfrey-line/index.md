---
name: Closed extension of the Sorgenfrey line
construction:
  operator: closed-extension
  args: [sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Theorems.ClosedExtensionOmega
forms:
  subject: the closed extension of the Sorgenfrey line
---
## Definition

Take the [closed extension](../../operators/closed-extension.md) of the
[Sorgenfrey line](../sorgenfrey-line/index.md). Its nonempty open sets
are the unions of a lower-limit open set with the singleton consisting
of the added point.

## Description

The extra point belongs to every nonempty open set, so every continuous
real-valued function is constant. The space inherits
[Lindelöfness](../../theorems/closed-extension-lindelof.md) from the
[line](../sorgenfrey-line/lindelof.md), but the
[failure of $\omega$-Lindelöfness](../sorgenfrey-line/omega-lindelof.md)
also [persists](../../theorems/closed-extension-omega-lindelof.md).
