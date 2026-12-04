---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerFranklinPower.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerFranklinPower.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), $M^{\circ} = M \setminus \{p_0\}$ is connected. Since $(d_n)$ is dense in $D$ and $d(c_{\langle n, k \rangle}, p_0) \to 0$ as $k \to \infty$, $M^{\circ}$ is dense in $X$, so $X$ is connected.

Define $\pi : X \to M$ by $\pi(z) = z$ for $z \in M^{\circ}$ and $\pi(x) = p_0$ for $x \in D$. Because every collar $C(D, \delta / 2, 1)$ maps into $B_M(p_0, \delta)$, $\pi$ is continuous. Because the Franklin–Rajagopalan space is zero-dimensional and Hausdorff, hence totally disconnected, its countable power $D$ is totally disconnected; thus every fibre of $\pi$ is totally disconnected.

If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection is contained in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $\pi(A) \cap \Delta_0$ and $\Delta_0 \setminus \pi(A)$, at least one part is a good trace $\delta_\alpha$ in the construction of $M$; the corresponding separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ then lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
