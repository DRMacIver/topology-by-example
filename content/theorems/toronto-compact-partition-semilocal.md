---
name: Small loops in Toronto spaces up to the compact partition number
kind: general
concerns: {properties: [toronto, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.TorontoSpace.semiSimple_of_le_compactPartitionNumber
---
## Statement

Every [Toronto space](../properties/toronto.md) of cardinality at most
the [compact partition number](compact-partition-number.md) is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Finite spaces are [Alexandrov](finite-implies-alexandrov.md) and
therefore [locally contractible](alexandrov-implies-locally-contractible.md).
For an infinite space, if all paths are constant then
[the loop condition is automatic](totally-path-disconnected-implies-semilocally-simply-connected.md).
Otherwise the space is
[path connected](infinite-toronto-not-totally-path-disconnected-implies-path-connected.md)
and hence [contractible](toronto-compact-partition-contraction.md).
The whole space then serves as a neighbourhood at each point.
$\blacksquare$
