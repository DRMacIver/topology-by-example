---
name: Maps from weakly infinite-dimensional spaces into the punctured gate space
kind: general
concerns:
  properties: [paracompact, weakly-infinite-dimensional, contractible]
  spaces: [punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.nullhomotopic_of_weakDimension
---
## Statement

Every map from a paracompact
[weakly infinite-dimensional space](../properties/weakly-infinite-dimensional.md)
into the [punctured gate space](../spaces/punctured-gate-space/index.md)
is nullhomotopic.

## Proof

The source [admits compatible indices](weak-dimension-compatible-indices.md).
Its [cylinder maps](compatible-cylinder-avoidance.md) into the
[gate space](../spaces/gate-space/index.md) therefore deform off the
[unstable apex](gate-space-instability.md) instantaneously. Apply
the [nullhomotopy criterion](puncturing-nullhomotopy.md) using the
[radial contraction](../spaces/gate-space/contractible.md). $\blacksquare$
