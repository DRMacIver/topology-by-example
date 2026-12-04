---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), $M^{\circ} = M \setminus \{p_0\}$ is connected. Since $(d_n)$ is dense in $D$ and $d(c_{\langle n, k \rangle}, p_0) \to 0$ as $k \to \infty$, $M^{\circ}$ is dense in $X$, so $X$ is connected.

We check that $C(P, H, K)$ (and hence its subspace $D$) is totally disconnected. Define the continuous height map $h : C(P, H, K) \to \mathbb{R}$ by $h(a^-) = h(a^+) = 0$ and $h(\iota_k(x, y)) = \min(y, 1) / (|k| + 1)$ on each layer $k \in \mathbb{Z}$; this is well-defined because $y = 0$ on the glued sets $H$ and $K$, continuous at both ideal points because $h \le 1 / (|k| + 1)$, and has countable range because all points with $y > 0$ have rational coordinates. Any connected subset $S \subseteq C(P, H, K)$ therefore has constant height $h(S) = \{c\}$. If $c > 0$, then $S$ lies in the countable regular Hausdorff (hence Lindelöf, normal, and functionally Hausdorff) subspace $\{w : h(w) \ne 0\}$, so $S$ has at most one point. If $c = 0$, every axis point $\iota_k(x, 0)$ has an open neighbourhood whose only zero-height point is itself, isolating it in $S$, while $a^-$ and $a^+$ are separated by disjoint open sets in the Hausdorff space $C(P, H, K)$; hence $S$ again has at most one point.

Define the continuous projection $\pi : X \to M$ by $\pi(z) = z$ on $M^{\circ}$ and $\pi(x) = p_0$ on $D$. Every fibre of $\pi$ is totally disconnected. If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection is contained in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $\pi(A) \cap \Delta_0$ and $\Delta_0 \setminus \pi(A)$ produces a good trace $\delta_\alpha$ whose separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
