---
value: false
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.not_perfectlyNormal
---
## Proof

Countable intersections of open sets are open: given a countable family $\mathcal{U}$ of open sets and $x \in \bigcap \mathcal{U}$, each $U \in \mathcal{U}$ contains a cylinder $C_{\alpha_U}(x)$ since [the cylinders form a neighbourhood base](zero-dimensional.md), and choosing a countable upper bound $\alpha < \omega_1$ for $\{\alpha_U : U \in \mathcal{U}\}$ gives $C_\alpha(x) \subseteq \bigcap \mathcal{U}$.

Fix any $x \in \mathbb{Z}^{\omega_1}$. The singleton $\{x\}$ is closed (the topology is an order topology), but [no singleton is open](scattered.md). If $\{x\}$ were a $G_\delta$ set, it would be a countable intersection of open sets and hence open, a contradiction. Thus not every closed set is a $G_\delta$ set, so the space is not perfectly normal. $\blacksquare$
