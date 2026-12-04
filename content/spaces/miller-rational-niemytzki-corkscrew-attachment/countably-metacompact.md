---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.countablyMetacompactSpace required_pos_ch
---
## Proof

As a subspace of the Niemytzki plane whose real axis $A = \mathbb{R} \times \{0\}$ is closed and discrete and whose open complement $P \setminus A$ is countable and $T_1$, the space $P$ is countably metacompact: for any countable open cover $\{U_n : n \in \mathbb{N}\}$ of $P$, shrinking tangent-disc neighbourhoods of axis points with least cover index $n$ into $\{y < 1 / (n + 1)\}$ yields a point-finite open family covering $A$, and adjoining a point-finite open refinement on the countable $T_1$ open subspace $P \setminus A$ covers $P$.

Because $P$ is countably metacompact and $H, K$ are disjoint closed subsets of $P$, the double Jones corkscrew $D = C(P, H, K)$ is countably metacompact. Given any countable open cover $\mathcal{U}$ of $X = M^{\circ} \sqcup D$, take a point-finite open refinement $\mathcal{V}_D$ of $\{U \cap D : U \in \mathcal{U}\}$ covering $D$, expand each $V \in \mathcal{V}_D$ to a union $G_V \subseteq U_V$ of collars supported on open subsets of $V$, and adjoin a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ of $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ covering the metrizable open subspace $M^{\circ}$. Because each point of $M^{\circ}$ lies in at most one annulus $A_{\langle n, k \rangle}$, the resulting family is a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
