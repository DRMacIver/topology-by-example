---
name: 'All continuous Hausdorff images are trivial'
order: 1
status: lean
lean: TopologyByExample.OrderedCantorPairs.constant
---
## Statement

Every continuous map from $L$ to a Hausdorff space is constant.

## Proof

Every continuous map from $K$ into the same target is
[constant](../../../theorems/ordered-pair-extension.md).
Changing finitely many entries in a point of $L$ preserves its
membership in $L$. Thus the
[finite changes theorem](../../../theorems/finite-changes-constant.md)
applies. $\blacksquare$
