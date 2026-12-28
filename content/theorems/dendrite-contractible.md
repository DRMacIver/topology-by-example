---
name: Dendrites are contractible
kind: general
concerns:
  properties: [compact, metrizable, locally-connected, contractible]
status: lean
lean: TopologyByExample.DendriteSpace.contractibleSpace
---
## Statement

Every dendrite is contractible. Here a dendrite is a nonempty compact
connected locally connected metrizable space with no
[simple closed curve](no-circle-unique-arcs.md). This includes
the one-point space.

## Proof

A compact metrizable space is separable and completely metrizable,
so local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Now [contract along the unique arcs](no-circle-contraction.md).
$\blacksquare$
