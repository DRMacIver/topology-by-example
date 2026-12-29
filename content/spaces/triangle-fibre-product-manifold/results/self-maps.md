---
name: The two possible homotopy classes of self-maps
order: 4
status: lean
lean: TopologyByExample.TriangleGroups.PairedPlanes.selfMap
---
## Statement

Every continuous map $M\to M$ is homotopic to a constant or to the
identity.

## Proof

By the [endomorphism theorem](../../../theorems/triangle-fibre-product-endomorphisms.md),
all endomorphisms of the [fundamental group](fundamental-group.md)
are trivial or inner. The space is [compact](../compact.md),
[path connected](../path-connected.md) and [aspherical](../aspherical.md)
with a [CW structure](../cw-complex.md), so the
[self-map criterion](../../../theorems/aspherical-self-maps.md) applies.
$\blacksquare$
