---
value: true
status: lean
lean: TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
---
## Proof

We first show that every countable intersection of open sets is open. Let $\mathcal{U}$ be a countable family of open sets and let $x \in \bigcap \mathcal{U}$. Since [the cylinders form a neighbourhood base](zero-dimensional.md), for each $U \in \mathcal{U}$ there is a countable ordinal $\alpha_U < \omega_1$ with $C_{\alpha_U}(x) \subseteq U$. Because $\mathcal{U}$ is countable, the ordinals $\alpha_U$ have a countable upper bound $\alpha < \omega_1$, and then $C_\alpha(x) \subseteq C_{\alpha_U}(x) \subseteq U$ for every $U \in \mathcal{U}$. Hence $C_\alpha(x) \subseteq \bigcap \mathcal{U}$, so $\bigcap \mathcal{U}$ is open.

Since the topology is an order topology, singletons are closed. For any countable set $D$, its complement $\bigcap_{y \in D} (\mathbb{Z}^{\omega_1} \setminus \{y\})$ is a countable intersection of open sets and therefore open, so $D$ is closed. For each $x \in D$, the set $D \setminus \{x\}$ is also countable and hence closed, so its open complement isolates $x$ in $D$; thus $D$ is discrete.

If a compact subset $K$ were infinite, it would contain a countably infinite subset $D$. As a closed subset of the compact set $K$, $D$ would be compact, and being discrete it would be finite, a contradiction. $\blacksquare$
