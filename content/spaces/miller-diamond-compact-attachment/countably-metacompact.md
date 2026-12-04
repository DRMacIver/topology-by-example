---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondCompact.countablyMetacompactSpace required_pos_diamond
---
## Proof

Let $\mathcal{U}$ be a countable open cover of $X = M^{\circ} \sqcup D$. Because $D$ is compact, it is countably metacompact, so the open cover $\{U \cap D : U \in \mathcal{U}\}$ of $D$ admits a finite (hence point-finite) open refinement $\mathcal{V}_D$ in $D$. For each $V \in \mathcal{V}_D$, choose $U_V \in \mathcal{U}$ with $V \subseteq U_V$. For each $x \in V$, choose an open neighbourhood $W_{V, x} \subseteq V$ of $x$, a radius $\varepsilon_{V, x} > 0$, and a scale function $s_{V, x} : \mathbb{N}^2 \to (0, 1]$ with $C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}) \subseteq U_V$, and set
$$G_V = \bigcup_{x \in V} C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}).$$
Then $G_V$ is open in $X$, satisfies $V \subseteq G_V \subseteq U_V$, and for every $z \in M^{\circ}$, $z$ belongs to at most one annulus $A_{\langle n, k \rangle}$; thus $z \in G_V$ implies $d_n \in V$, so $z$ belongs to $G_V$ for only finitely many $V \in \mathcal{V}_D$. For $y \in D$, $y \in G_V$ implies $y \in V$, which likewise holds for only finitely many $V \in \mathcal{V}_D$.

Meanwhile, $M^{\circ}$ is metrizable and hence countably metacompact, so $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ admits a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ in $M^{\circ}$ (consisting of sets open in $X$ and disjoint from $D$). The union $\{G_V : V \in \mathcal{V}_D\} \cup \mathcal{V}_{M^{\circ}}$ is a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
