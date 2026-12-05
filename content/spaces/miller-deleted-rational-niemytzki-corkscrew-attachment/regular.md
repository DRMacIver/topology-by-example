---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.regularSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.regularSpace required_pos_ch
---
## Proof

Because $P$ is a subspace of the regular Niemytzki plane, $P$ is regular, and the double Jones corkscrew $C(P, H, K)$ inherits regularity from $P$; hence its subspace $D$ is regular.

To verify regularity of $X = M^{\circ} \sqcup D$, note first that every $z \in M^{\circ}$ has a local base of closed metric balls $\overline{B}_M(z, \delta)$ with $\delta < d(z, p_0) / 3$, which remain closed in $X$ because the collar $C(D, \delta, 1)$ is disjoint from $\overline{B}_M(z, \delta)$.

Now let $x \in D$ and let $W \subseteq X$ be an open neighbourhood of $x$. Choose a collar $C(U, \varepsilon, s) \subseteq W$ with $x \in U$. Since $D$ is regular, choose an open neighbourhood $V \subseteq D$ of $x$ with $\overline{V}^D \subseteq U$, and set $C' = C(V, \varepsilon / 2, s / 2)$. Any $z \in M^{\circ} \cap \overline{C'}^X$ must belong to a closed ball $\overline{B}_M(c_{\langle n, k \rangle}, \frac{1}{2} s(n, k) r_{\langle n, k \rangle}) \subseteq B_M(c_{\langle n, k \rangle}, s(n, k) r_{\langle n, k \rangle})$ for some $\langle n, k \rangle$ with $d_n \in V$ and $d(c_{\langle n, k \rangle}, p_0) < \varepsilon / 2$, because the family of balls in $C'$ is locally finite in $M^{\circ}$. Any $y \in D \cap \overline{C'}^X$ must lie in $\overline{V}^D \subseteq U$, because any open $G \subseteq D$ disjoint from $V$ produces a collar $C(G, 1, 1)$ disjoint from $C'$. Therefore $\overline{C'}^X \subseteq C(U, \varepsilon, s) \subseteq W$, so $X$ is regular. $\blacksquare$
