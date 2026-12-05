---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerStoneCechNaturals.biconnectedSpace required_pos_ch
---
## Proof

Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), $M^{\circ} = M \setminus \{p_0\}$ is connected. Since $(d_n)$ is dense in $D$ and the radii of the annuli tend to $0$, every nonempty collar meets $M^{\circ}$, so $M^{\circ}$ is dense in $X$ and $X$ is connected.

Define $\pi : X \to M$ by $\pi(z) = z$ for $z \in M^{\circ}$ and $\pi(x) = p_0$ for $x \in D$. Because every collar $C(D, \delta, 1)$ maps into $B_M(p_0, \delta)$, $\pi$ is continuous. Because $D = \beta\mathbb{N}$ is zero-dimensional and Hausdorff, hence totally disconnected, every fibre of $\pi$ is totally disconnected.

If $A, B \subseteq X$ were disjoint connected subsets each with at least two points, then $\pi(A)$ and $\pi(B)$ would be connected subsets of $M$ each with at least two points whose intersection is contained in $\{p_0\}$, hence disjoint from the countable dense seed $\Delta_0$ of $M$. Partitioning $\Delta_0$ into $\pi(A) \cap \Delta_0$ and $\Delta_0 \setminus \pi(A)$, at least one part is a good trace $\delta_\alpha$ in the construction of $M$; the corresponding separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ then lies entirely in $\pi(A)$ or entirely in $M \setminus \pi(A)$, contradicting that both $\pi(A)$ and $\pi(B)$ are dense in $M$ and must meet every separating set. Therefore $X$ is biconnected. $\blacksquare$
