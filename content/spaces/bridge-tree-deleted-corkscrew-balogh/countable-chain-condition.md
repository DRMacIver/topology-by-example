---
value: false
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.not_countableChainCondition
---
## Proof

For any vertex $w$, let $U_w$ be the set of all strict descendants of $w$ in the attachment tree. The preimage of $U_w$ in $S$ is empty, its preimage in the bridge attached at $w$ is the open set of ordinary points, its preimage in the bridge attached at any vertex in $U_w$ is the open complement of $\{r_n : n \in \mathbb{N}\}$, and its preimage in every other bridge is empty. Hence each $U_w$ is open and nonempty. For distinct children $w_1, w_2$ of $a_0$, the sets $U_{w_1}$ and $U_{w_2}$ are disjoint because every vertex has a unique ancestor at stage $1$. Since $a_0$ has $\mathfrak{c}$ children, this gives an uncountable pairwise disjoint family of nonempty open sets. $\blacksquare$
