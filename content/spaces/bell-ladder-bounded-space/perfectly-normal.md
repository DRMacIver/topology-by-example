---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.bellLadder_not_perfectlyNormalSpace
---
## Proof

Over the constant-$1$ binary sequence, the points of the bounded space are the cuts $c(\alpha)$ of the graph of $\emptyset$ for $\alpha < \omega_1$, forming a closed subspace homeomorphic to $\omega_1$ with the order topology. The subset $L = \{c(\lambda) : \lambda < \omega_1 \text{ is a limit ordinal}\}$ is closed in this subspace and hence closed in the space. If $L = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open, then for each $n$ the set $\{\alpha < \omega_1 : c(\alpha) \notin U_n\}$ must be bounded by some $\beta_n < \omega_1$ (otherwise an increasing sequence outside $U_n$ would converge to a limit cut in $L \setminus U_n$). Setting $\gamma = (\sup_n \beta_n) + 1$, the successor cut $c(\gamma)$ lies in $\bigcap_n U_n = L$, a contradiction. Thus $L$ is not a $G_\delta$ set, and the space is not perfectly normal. $\blacksquare$
