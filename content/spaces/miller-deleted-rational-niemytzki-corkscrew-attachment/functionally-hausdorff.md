---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.functionallyHausdorffSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.functionallyHausdorffSpace required_pos_ch
---
## Proof

We first verify that $D = C(P, H, K) \setminus \{a^-\}$ is functionally Hausdorff, and then lift separation to $X = M^{\circ} \sqcup D$.

*Functional Hausdorffness of $D$.* Any two distinct points of $D$ include at least one layer point $q$ in some layer $n \in \mathbb{Z}$. Because $P$ is zero-dimensional and regular, $q$ admits a small open neighbourhood inside the two layers meeting at $q$ separated by a continuous function $g : P \to [0, 1]$ that vanishes at $q$ and equals $1$ on $H$ or $K$ as needed so that $g$ extends continuously by $1$ on all other layers and at $a^+$. Thus any two distinct points of $D$ are separated by a continuous function $D \to [0, 1]$.

*Functional Hausdorffness of $X$.* Let $x, y \in X$ be distinct. If $x \in M^{\circ}$, pick $0 < \delta < \min(d(x, p_0) / 3, d(x, y))$ (taking $\delta = d(x, p_0) / 3$ if $y \in D$); the continuous bump function $z \mapsto \min(d(z, x) / \delta, 1)$ on $M^{\circ}$ extended by $1$ on $D$ separates $x$ from $y$. Exchanging the roles of $x$ and $y$ covers $y \in M^{\circ}$. If $x, y \in D$, pick a continuous $g : D \to [0, 1]$ with $g(x) = 0$ and $g(y) = 1$, and extend $g$ continuously to $f : X \to [0, 1]$ by setting $f(z) = \max(g(d_n), \min(d(z, c_{\langle n, k \rangle}) / r_{\langle n, k \rangle}, 1))$ on each ball $B_M(c_{\langle n, k \rangle}, r_{\langle n, k \rangle})$ and $f(z) = 1$ elsewhere in $M^{\circ}$; then $f$ is continuous on $X$ with $f(x) = 0$ and $f(y) = 1$. $\blacksquare$
