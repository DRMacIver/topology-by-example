---
value: false
status: lean
lean: TopologyByExample.OpenNatTychonoffPlank.not_locallyConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally connected. Because $\iota_1 : B \to Y$ is an open embedding, the Tychonoff plank $B$ is locally connected: every open neighbourhood $U$ of $x \in B$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a connected neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is a connected neighbourhood of $x$ in $B$.

Because $B$ is scattered and Hausdorff (hence T₁), it is totally disconnected (since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)). Local connectedness then implies that $B$ is discrete (since [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)). However, $B$ is compact (being a product of two compact spaces), so [compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md) implies that $B$ is finite, contradicting that $B$ is infinite. $\blacksquare$
