---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.regularSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.regularSpace required_pos_ch
---
## Proof

Because $P$ is a subspace of the regular Niemytzki plane, $P$ is regular, and the double Jones corkscrew $D = C(P, H, K)$ is regular. Every point $z \in M^{\circ}$ has a local base of closed metric balls $\overline{B}_M(z, \delta)$ with $\delta < d(z, p_0) / 3$, which remain closed in $X$ because $C(D, \delta, 1)$ is disjoint from $\overline{B}_M(z, \delta)$.

For $x \in D$ and an open neighbourhood $W \subseteq X$ of $x$, choose a collar $C(U, \varepsilon, s) \subseteq W$ with $x \in U$. By regularity of $D$, pick an open neighbourhood $V \subseteq D$ of $x$ with $\overline{V}^D \subseteq U$, and set $C' = C(V, \varepsilon / 2, s / 2)$. Because the balls of $C'$ are locally finite in $M^{\circ}$ and disjoint from any collar $C(G, 1, 1)$ with $G \cap V = \emptyset$, we have $\overline{C'}^X \subseteq C(U, \varepsilon, s) \subseteq W$. Hence $X$ is regular. $\blacksquare$
