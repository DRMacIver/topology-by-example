---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondSum.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.biconnectedSpace required_pos_diamond
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), $M^{\circ} = M \setminus \{p_0\}$ is connected. Because $(d_n)$ is dense in $D$ and the radii of the annuli tend to $0$, $M^{\circ}$ is dense in $X$, so $X$ is connected.

Both $Y$ and its one-point compactification $K$ are totally disconnected (each point of $Y$ has a local base of compact clopen sets $N(p, k)$ that remain clopen in $K$), so their disjoint sum $D = K \sqcup Y$ is totally disconnected. Define $\pi : X \to M$ by $\pi(z) = z$ on $M^{\circ}$ and $\pi(x) = p_0$ on $D$; then $\pi$ is continuous and every fibre of $\pi$ is totally disconnected.

If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection lies in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $\pi(A) \cap \Delta_0$ and $\Delta_0 \setminus \pi(A)$, at least one part is a good trace $\delta_\alpha$ in the construction of $M$; the corresponding separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ then lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
