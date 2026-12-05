---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.countablyMetacompactSpace required_pos_ch
---
## Proof

We first show that $P$ is countably metacompact, deduce the same for $C(P, H, K)$ and $D$, and conclude for $X = M^{\circ} \sqcup D$.

*Countable metacompactness of $P$.* Let $\mathcal{U} = \{U_n : n \in \mathbb{N}\}$ be a countable open cover of $P$. The axis $A = \mathbb{R} \times \{0\}$ is closed and discrete in $P$: each $(x, 0)$ has a tangent-disc neighbourhood $W_x$ meeting $A$ only at $(x, 0)$. For each $x \in \mathbb{R}$, let $n(x)$ be the least index with $(x, 0) \in U_{n(x)}$, and set $G_n = \bigcup_{n(x) = n} (U_n \cap W_x \cap \{y < 1 / (n + 1)\})$. Each $G_n$ is open and contained in $U_n$, every axis point $(x, 0)$ lies only in $G_{n(x)}$, and every upper rational point $(q_1, q_2)$ with $q_2 > 0$ lies in $G_n$ only for $n + 1 < 1 / q_2$. Meanwhile, $P \setminus A$ is open, countable, and $T_1$, hence countably metacompact, so $\{U_n \cap (P \setminus A)\}$ admits a point-finite open refinement $\mathcal{V}$ covering $P \setminus A$. Combining $\{G_n : n \in \mathbb{N}\}$ with $\mathcal{V}$ gives a point-finite open refinement of $\mathcal{U}$ covering $P$.

*Countable metacompactness of $D$.* Because $P$ is countably metacompact and $H, K$ are disjoint closed subsets of $P$, the double Jones corkscrew $C(P, H, K)$ is countably metacompact. The deleted corkscrew $D$ is an open $F_\sigma$ subset of $C(P, H, K)$ (it is the countable union of the closed layers $\iota_n(P)$ for $n \in \mathbb{Z}$ together with $\{a^+\}$), and an open cover of $D$ is refined by restricting to finitely many layers around each point of $D$ together with a single member covering a tail neighbourhood of $a^+$; thus $D$ is countably metacompact.

*Countable metacompactness of $X$.* Given any countable open cover $\mathcal{U}$ of $X$, take a point-finite open refinement $\mathcal{V}_D$ of $\{U \cap D : U \in \mathcal{U}\}$ covering $D$, expand each $V \in \mathcal{V}_D$ to a union $G_V \subseteq U_V$ of collars supported on open subsets of $V$, and adjoin a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ of $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ covering the metrizable open subspace $M^{\circ}$. Because each point of $M^{\circ}$ lies in at most one annulus $A_{\langle n, k \rangle}$, the family $\{G_V : V \in \mathcal{V}_D\} \cup \mathcal{V}_{M^{\circ}}$ is a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
