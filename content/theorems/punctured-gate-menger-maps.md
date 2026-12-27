---
name: Maps from Menger spaces into the punctured gate space
kind: general
concerns:
  properties: [menger, contractible, weakly-contractible]
  spaces: [punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.nullhomotopic_of_menger
---
## Statement

Every map from a [Menger space](../properties/menger.md) into the
[punctured gate space](../spaces/punctured-gate-space/index.md) is
nullhomotopic.

## Proof

For any such source the [cylinder deformation theorem](unstable-point-menger-cylinder.md)
applies to the [unstable apex](gate-space-instability.md).
The [whole space contracts](../spaces/gate-space/contractible.md),
so the [nullhomotopy criterion](puncturing-nullhomotopy.md)
applies. $\blacksquare$
