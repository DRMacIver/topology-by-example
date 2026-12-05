---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerScottArens.t25Space
lean_proof: TopologyByExample.S2MillerRefinements.MillerScottArens.t25Space required_pos_ch
---
## Proof

Let $x$ and $y$ be distinct points of $X = M^{\circ} \sqcup D$. We construct open neighbourhoods of $x$ and $y$ with disjoint closures in $X$.

*Case $x, y \in M^{\circ}$.* Choose $0 < \delta < \frac{1}{4} \min(d(x, y), d(x, p_0), d(y, p_0))$. Then $\overline{B}_M(x, \delta)$ and $\overline{B}_M(y, \delta)$ are disjoint closed subsets of $M^{\circ}$ that stay disjoint from $C(D, \delta, 1)$, so they remain closed in $X$ and contain the open neighbourhoods $B_M(x, \delta)$ and $B_M(y, \delta)$.

*Case $x \in M^{\circ}$ and $y \in D$.* Set $\varepsilon = d(x, p_0) / 4 > 0$. Every annulus $A_j$ with $d(c_j, p_0) < \varepsilon$ satisfies $d(z, p_0) < \frac{3}{2} \varepsilon < \frac{1}{2} d(x, p_0)$ for all $z \in A_j$, while every $z \in \overline{B}_M(x, \varepsilon)$ has $d(z, p_0) \ge \frac{3}{4} d(x, p_0)$. Thus the closures of $B_M(x, \varepsilon)$ and $C(D, \varepsilon, 1)$ in $X$ are disjoint. Exchanging the roles of $x$ and $y$ handles $x \in D$ and $y \in M^{\circ}$.

*Case $x, y \in D$.* Because [Scott's modified Arens square is Urysohn](../scott-arens-square/index.md), there exist open neighbourhoods $U, V \subseteq D$ of $x$ and $y$ whose closures $\overline{U}^D$ and $\overline{V}^D$ in $D$ are disjoint. Let $C_1 = C(U, 1, 1/2)$ and $C_2 = C(V, 1, 1/2)$. Because the annuli $A_{\langle n, k \rangle}$ are pairwise disjoint and $U \cap V = \emptyset$, no point of $M^{\circ}$ lies in both $\overline{C_1}^X$ and $\overline{C_2}^X$ (each closure in $M^{\circ}$ consists of the closed balls $\overline{B}_M(c_{\langle n, k \rangle}, \frac{1}{2} r_{\langle n, k \rangle})$ for $d_n \in U$, respectively $d_n \in V$, which lie in disjoint annuli). On $D$, we have $\overline{C_1}^X \cap D \subseteq \overline{U}^D$ and $\overline{C_2}^X \cap D \subseteq \overline{V}^D$, which are disjoint. Hence $\overline{C_1}^X \cap \overline{C_2}^X = \emptyset$. $\blacksquare$
