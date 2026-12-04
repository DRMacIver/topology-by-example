---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), $M^{\circ} = M \setminus \{p_0\}$ is connected. Since $(d_n)$ is dense in $D$ and $d(c_{\langle n, k \rangle}, p_0) \to 0$ as $k \to \infty$, $M^{\circ}$ is dense in $X$, so $X$ is connected.

To see that $D = C(P, H, K)$ is totally disconnected, define the continuous height map $h : D \to \mathbb{R}$ by $h(a^-) = h(a^+) = 0$ and $h(\iota_k(x, y)) = \min(y, 1) / (|k| + 1)$ on each layer $k \in \mathbb{Z}$. Its range is countable because all points with $y > 0$ have rational coordinates, so every connected subset $S \subseteq D$ has constant height $c$. If $c > 0$, then $S$ lies in the countable regular Hausdorff (hence Lindelöf, normal, and functionally Hausdorff) subspace $\{w \in D : h(w) \ne 0\}$, so $S$ has at most one point. If $c = 0$, every axis point $\iota_k(x, 0)$ has an open neighbourhood in $D$ whose only height-$0$ point is itself, isolating it in $S$, while $a^-$ and $a^+$ are separated by disjoint open sets in the Hausdorff space $D$; hence $S$ again has at most one point.

Define the continuous projection $\pi : X \to M$ by $\pi(z) = z$ on $M^{\circ}$ and $\pi(x) = p_0$ on $D$. Every fibre of $\pi$ is totally disconnected. If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection is contained in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $\pi(A) \cap \Delta_0$ and $\Delta_0 \setminus \pi(A)$ yields a good trace $\delta_\alpha$ whose separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
