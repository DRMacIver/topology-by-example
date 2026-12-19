---
name: Closed extension of the countably branching fan
construction:
  operator: closed-extension
  args: [branch-fan]
forms:
  subject: the closed extension of the countably branching fan
---
## Definition

Adjoin a point $p$ to the [countably branching fan](../branch-fan/index.md)
to form its [closed extension](../../operators/closed-extension.md).
The open sets are the empty set and all sets $U\cup\{p\}$ with $U$
open in the fan.

## Description

The space is [countable](../../theorems/closed-extension-countable.md).
Every nonempty open set contains the
[generic point](../../theorems/closed-extension-has-generic-point.md)
$p$, so the space is
[locally contractible](../../theorems/has-generic-point-implies-locally-contractible.md).
The fan [fails to be $k$-Lindelöf](../branch-fan/k-lindelof.md), a
failure that [persists in the extension](../../theorems/closed-extension-k-lindelof.md).
