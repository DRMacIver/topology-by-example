---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerArensFort.biconnectedSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerArensFort.biconnectedSpace required_pos_ch
---
## Proof

We show that $X$ is connected and that no two disjoint connected subsets of $X$ each contain at least two points.

*Connectedness.* Because [Miller's biconnected set is biconnected](../miller-biconnected-set/biconnected.md) and [has no dispersion point](../miller-biconnected-set/has-dispersion-point.md), the punctured subspace $M^{\circ} = M \setminus \{p_0\}$ is connected. Every nonempty open collar $C(U, \varepsilon, s)$ meets $M^{\circ}$: since $(d_n)$ is dense in $D$, there exists $n$ with $d_n \in U$, and since $d(c_{\langle n, k \rangle}, p_0) \to 0$ as $k \to \infty$, there exists $k$ with $c_{\langle n, k \rangle} \in C(U, \varepsilon, s) \cap M^{\circ}$. Hence $M^{\circ}$ is a dense connected subset of $X$, so $X$ is connected.

*Biconnectedness.* Define the projection $\pi : X \to M$ by $\pi(z) = z$ for $z \in M^{\circ}$ and $\pi(x) = p_0$ for $x \in D$. For every open ball $B_M(p_0, \delta)$, the collar $C(D, \delta / 2, 1)$ maps into $B_M(p_0, \delta)$ because $d(z, p_0) < \frac{3}{2} d(c_j, p_0)$ for every $z \in A_j$; hence $\pi$ is continuous. Every fibre of $\pi$ is either a singleton in $M^{\circ}$ or the totally disconnected subspace $D$.

Suppose for contradiction that $A, B \subseteq X$ are disjoint connected subsets each containing at least two points. Because every fibre of $\pi$ is totally disconnected, both $\pi(A)$ and $\pi(B)$ are connected subsets of $M$ containing at least two points. Since $\pi$ is injective on $M^{\circ}$ and $A \cap B = \emptyset$, we have $\pi(A) \cap \pi(B) \subseteq \{p_0\}$. However, $p_0 \notin \Delta_0$, where $\Delta_0$ is the countable dense seed of $M$, so $\pi(A) \cap \pi(B) \cap \Delta_0 = \emptyset$. Setting $D_1 = \pi(A) \cap \Delta_0$ and $D_2 = \Delta_0 \setminus D_1$, at least one of $D_1$ or $D_2$ is locally dense in a Cantor strip window of the ambient bucket-handle continuum and is therefore a good trace $\delta_\alpha$ in the construction of $M$. The corresponding separating curve trace $S_\alpha = M \cap J_\alpha \subseteq \delta_\alpha$ separates $M$, yet lies either entirely in $\pi(A)$ (hence disjoint from $\pi(B)$, because $\delta_\alpha \subseteq \Delta_0$ misses $p_0$) or entirely in $M \setminus \pi(A)$. This contradicts that every connected subset of $M$ with at least two points is dense in $M$ and therefore meets every separating set. Thus $X$ is biconnected. $\blacksquare$
