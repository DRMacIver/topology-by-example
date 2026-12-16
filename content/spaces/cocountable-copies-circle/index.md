---
name: Cocountable copies of the circle
construction:
  operator: cocountable-copies
  args: [circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableCopies (Circle)
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the space of cocountable copies of the circle
---
## Definition

Form the space of [cocountable copies](../../operators/cocountable-copies.md)
of the [circle](../circle/index.md), with one central copy and
one outer copy for each real number.

## Description

The circle has an [infinite fundamental group](../circle/finite-fundamental-group.md).
At some central point, every neighbourhood therefore contains a loop
which is essential in the whole space, so
[semilocal simple connectivity fails](../../theorems/cocountable-copies-semilocally-simply-connected.md).
The [Euler characteristic](../circle/euler-characteristic-zero.md)
[stays zero](../../theorems/cocountable-copies-euler-characteristic-zero.md).
