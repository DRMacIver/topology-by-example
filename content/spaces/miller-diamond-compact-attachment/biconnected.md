---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.biconnectedSpace required_pos_diamond
---
## Proof

We show that $X$ is connected and that no two disjoint connected subsets of $X$ each contain at least two points.

*Connectedness.* Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), the open subspace $M^{\circ} = M \setminus \{p_0\}$ is connected. Since $(d_n)$ is dense in $D$ and $d(c_{\langle n, k \rangle}, p_0) \to 0$ as $k \to \infty$, every nonempty open collar meets $M^{\circ}$, so $M^{\circ}$ is dense in $X$. Hence $X$ is connected.

*Total disconnectedness of $D$.* Every point $p \in Y$ has a local base of compact clopen sets $N(p, k)$, which remain clopen in $D$. If $S \subseteq D$ is connected and contains two distinct points $x$ and $y$, then at least one of them (say $x$) lies in $Y$; choosing $k$ with $y \notin N(x, k)$ separates $S$ into $S \cap N(x, k)$ and $S \setminus N(x, k)$, a contradiction. Thus $D$ is totally disconnected.

*Biconnectedness.* Define $\pi : X \to M$ by $\pi(z) = z$ on $M^{\circ}$ and $\pi(x) = p_0$ on $D$. Because every collar $C(D, \delta / 2, 1)$ maps into $B_M(p_0, \delta)$, $\pi$ is continuous. Every fibre of $\pi$ is either a singleton or the totally disconnected space $D$. If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection is contained in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $D_1 = \pi(A) \cap \Delta_0$ and $D_2 = \Delta_0 \setminus D_1$, at least one of $D_1, D_2$ is a good trace $\delta_\alpha$ in the construction of $M$; the corresponding separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ then lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
