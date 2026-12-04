---
value: false
status: lean
lean: TopologyByExample.OpenNatKhalimskyOmegaOne.not_locallyPathConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally path connected. Because $\iota_1 : B \to Y$ is an open embedding, the Khalimsky topology on $\omega_1 + 1$ is also locally path connected: every open neighbourhood $U$ of $x \in B$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a path-connected neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is then a path-connected neighbourhood of $x$ in $B$. Since $B$ is [connected](../khalimsky-omega-one/connected.md), local path connectedness implies that $B$ is path connected (since [connected locally path-connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md)), contradicting that it is [not path connected](../khalimsky-omega-one/path-connected.md). $\blacksquare$
