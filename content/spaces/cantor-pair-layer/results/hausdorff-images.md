---
name: 'Every continuous map to a Hausdorff space is constant'
order: 1
status: lean
lean: TopologyByExample.OrderedCantorPairs.constant
---
## Statement

Every continuous map from the
[homogeneous layer](../index.md) $L$ to a
[Hausdorff](../../../properties/t2.md) space is constant.

## Proof

Cantor space has no isolated points, so every continuous map from its
ordered pair extension $K$ into the same target is
[constant](../../../theorems/ordered-pair-extension.md).
Changing finitely many entries in a point of $L$ preserves its
membership in $L$. Thus the
[finite changes theorem](../../../theorems/finite-changes-constant.md)
applies. $\blacksquare$
