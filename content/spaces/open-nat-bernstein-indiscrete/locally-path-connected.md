---
value: false
status: lean
lean: TopologyByExample.OpenNatBernsteinIndiscrete.not_locallyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally path connected. Because $\iota_1 : B \to Y$ is an open embedding, $B = A \times P$ is locally path connected, and hence its factor $A$ is locally path connected (since [a nonempty product is locally path connected only if each factor is](../../theorems/product-locally-path-connected.md)). Because $A$ is also [totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md), $A$ is discrete (since [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)). As $A$ is [connected](../bernstein-connected-set/connected.md), $A$ has at most one point (since [connected totally disconnected spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)), contradicting that $A$ has [cardinality $\mathfrak{c}$](../bernstein-connected-set/cardinality-c.md). $\blacksquare$
