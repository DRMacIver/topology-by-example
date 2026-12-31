---
property: locally-orderable
value: false
status: lean
lean: TopologyByExample.JonesGraph.Example.not_locallyOrderable
lean_proof: 'TopologyByExample.JonesGraph.Example.not_locallyOrderable A'
---
The graph is [connected](connected.md) and [metrizable](metrizable.md),
hence [regular](../../../theorems/metrizable-implies-regular.md). Local orderability would therefore imply
[local connectedness](../../../theorems/locally-orderable-regular-connected-implies-locally-connected.md),
contrary to the [neighbourhood obstruction](locally-connected.md).
$\blacksquare$
