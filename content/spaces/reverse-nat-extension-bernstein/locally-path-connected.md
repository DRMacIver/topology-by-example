---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.not_locallyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally path connected. Because $\iota_1 : X \to Y$ is an open embedding, Bernstein's connected set $X$ is also locally path connected: any open neighbourhood $U$ of $x \in X$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a path-connected open neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is a path-connected open neighbourhood of $x$ in $X$.

Because $X$ is also [totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md), $X$ is discrete (since [totally path disconnected locally path connected spaces are discrete](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md)). As $X$ is [connected](../bernstein-connected-set/connected.md), $X$ has at most one point (since [connected totally disconnected spaces have at most one point](../../theorems/connected-totally-disconnected-implies-subsingleton.md)), contradicting that $X$ has [cardinality $\mathfrak{c}$](../bernstein-connected-set/cardinality-c.md). $\blacksquare$
