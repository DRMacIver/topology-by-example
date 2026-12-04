---
value: false
status: lean
lean: TopologyByExample.OpenNatCantorIndiscrete.not_locallyConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally connected. Because $\iota_1 : B \to Y$ is an open embedding, $B = C \times P$ is locally connected, and hence its factor $C$ is locally connected (since [a nonempty product is locally connected only if each factor is](../../theorems/product-locally-connected.md)). Because the Cantor set $C$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), local connectedness forces $C$ to be discrete (since [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)), contradicting that $C$ is [not discrete](../../theorems/countable-power-discrete.md). $\blacksquare$
