---
name: Path components of normal P-spaces are weakly contractible
kind: general
concerns:
  properties: [normal, p-space, weakly-contractible]
status: lean
lean: TopologyByExample.PSpace.weakContractible_pathComponent
---
## Statement

Each path component of a [normal](../properties/normal.md)
[P-space](../properties/p-space.md) is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Each connected component is closed, hence is itself a normal P-space.
It is [strongly connected](p-space-connected-strongly-connected.md)
and therefore
[ultraconnected](normal-strongly-connected-implies-ultraconnected.md).
It follows that it is
[path connected](ultraconnected-implies-path-connected.md), so it is a
path component, and
[weakly contractible](ultraconnected-p-space-nonempty-implies-weakly-contractible.md).
$\blacksquare$
