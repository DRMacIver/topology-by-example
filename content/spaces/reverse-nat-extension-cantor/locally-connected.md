---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionCantor.not_locallyConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally connected. Because $\iota_1 : X \to Y$ is an open embedding, the Cantor set $X$ is also locally connected: any open neighbourhood $U$ of $x \in X$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a connected open neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is a connected open neighbourhood of $x$ in $X$.

Since $X$ is [totally disconnected](../../theorems/countable-power-totally-disconnected.md), local connectedness implies that $X$ is discrete (since [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)), contradicting that the Cantor set is [not discrete](../../theorems/countable-power-discrete.md). $\blacksquare$
