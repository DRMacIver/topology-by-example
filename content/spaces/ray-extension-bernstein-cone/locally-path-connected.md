---
value: false
status: lean
lean: TopologyByExample.RayExtensionBernsteinCone.not_locallyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally path connected. Because $\iota_1 : X \to Y$ is an open embedding, $X = C_u(A)$ is locally path connected: any open neighbourhood $U$ of $x \in X$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a path-connected open neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is then a path-connected open neighbourhood of $x$ in $X$.

Since [local path connectedness of the uniform-height cone reflects to the base](../../theorems/uniform-cone-locally-path-connected-reflection.md), $A$ is locally path connected. Because $A$ is also [totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md), $A$ is discrete (since [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)). As $A$ is [connected](../bernstein-connected-set/connected.md), $A$ has at most one point (since [connected totally disconnected spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)), contradicting that $A$ has [cardinality $\mathfrak{c}$](../bernstein-connected-set/cardinality-c.md). $\blacksquare$
