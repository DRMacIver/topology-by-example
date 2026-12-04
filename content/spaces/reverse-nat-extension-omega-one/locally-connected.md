---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionOmegaOne.not_locallyConnectedSpace
---
## Proof

Suppose for a contradiction that $Y$ is locally connected. Because $\iota_1 : X \to Y$ is an open embedding, $X = \omega_1$ is locally connected: any open neighbourhood $U$ of $x \in X$ lifts to an open neighbourhood $\iota_1(U)$ of $\iota_1(x)$ in $Y$, which contains a connected open neighbourhood $V$ of $\iota_1(x)$, and $\iota_1^{-1}(V) \subseteq U$ is a connected open neighbourhood of $x$ in $X$.

Because $X = \omega_1$ is [linearly orderable](../omega-one/linearly-orderable.md), it is Hausdorff (since [linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md)) and hence T₁; since $X$ is also [scattered](../omega-one/scattered.md), it is totally disconnected (since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)). Therefore $X$ is discrete (since [locally connected totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)). However, the first infinite ordinal $\omega \in \omega_1$ is not isolated in the order topology on $\omega_1$: every basic open neighbourhood $\{\beta \in \omega_1 : \alpha < \beta < \gamma\}$ of $\omega$ with $\alpha < \omega < \gamma$ contains the successor ordinal $\alpha + 1 < \omega$. This contradiction shows that $Y$ is not locally connected. $\blacksquare$
