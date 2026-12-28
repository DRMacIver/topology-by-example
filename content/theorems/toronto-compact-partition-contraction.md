---
name: Contracting a Toronto space up to the compact partition number
kind: general
concerns: {properties: [toronto, path-connected, contractible]}
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_le_compactPartitionNumber
---
## Statement

Every infinite [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) of cardinality at most the
[compact partition number](compact-partition-number.md) is
[contractible](../properties/contractible.md).

## Proof

If the space fails T₁, a
[contraction exists at every infinite cardinality](infinite-toronto-not-t1-implies-contractible.md).
In the T₁ case choose two distinct points and a path joining them.
Its image has cardinality at least the
[compact partition number](compact-partition-path-bound.md).
The image thus has the same cardinality as the whole space.
Apply the [full path criterion](toronto-full-path-contraction.md).
$\blacksquare$
