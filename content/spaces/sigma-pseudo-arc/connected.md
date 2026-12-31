---
value: true
status: lean
lean: TopologyByExample.SigmaPseudoArc.preconnectedSpace
---
For each finite subset $F \subseteq \mathbb{R}$, let $K_F = \{x \in \Sigma(\mathbb{R}, P) : \operatorname{supp}(x) \subseteq F\}$. Each $K_F$ is homeomorphic to the finite power $P^F$, which is connected because the pseudo-arc $P$ is [connected](../pseudo-arc/connected.md). All $K_F$ contain the constant basepoint $e_{\mathrm{const}}$, so their union $U = \bigcup_{F \text{ finite}} K_F$ is connected. Moreover, $U$ is dense in $\Sigma(\mathbb{R}, P)$: for any $x \in \Sigma(\mathbb{R}, P)$, the finite truncations restricting $x$ to finite sets $F \subseteq \mathbb{R}$ (and setting all other coordinates to $e$) converge to $x$ in the product topology. The closure of a connected set is connected, so $\Sigma(\mathbb{R}, P) = \overline{U}$ is connected. $\blacksquare$
