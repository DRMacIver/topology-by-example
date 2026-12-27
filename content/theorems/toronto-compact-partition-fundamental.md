---
name: Fundamental groups of Toronto spaces up to the compact partition number
kind: general
concerns: {properties: [toronto, finitely-generated-fundamental-group]}
status: lean
lean: TopologyByExample.TorontoSpace.fg_of_le_compactPartitionNumber
---
## Statement

Every [Toronto space](../properties/toronto.md) of cardinality at
most the [compact partition number](compact-partition-number.md)
has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

The cardinality bound gives
[semilocal simple connectivity](toronto-compact-partition-semilocal.md).
For Toronto spaces this implies
[finite generation](toronto-semilocally-simply-connected-implies-finitely-generated-fundamental-group.md).
$\blacksquare$
