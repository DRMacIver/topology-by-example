---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondSum.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.countablyMetacompactSpace required_pos_diamond
---
## Proof

Because $K$ is compact and $Y$ is perfectly normal, both $K$ and $Y$ are countably metacompact, and hence their disjoint sum $D = K \sqcup Y$ is countably metacompact. Let $\mathcal{U}$ be a countable open cover of $X = M^{\circ} \sqcup D$. Then $\{U \cap D : U \in \mathcal{U}\}$ admits a point-finite open refinement $\mathcal{V}_D$ in $D$. For each $V \in \mathcal{V}_D$, pick $U_V \in \mathcal{U}$ with $V \subseteq U_V$; for each $x \in V$, pick an open neighbourhood $W_{V, x} \subseteq V$ of $x$, $\varepsilon_{V, x} > 0$, and $s_{V, x} \in (0, 1]$ with $C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}) \subseteq U_V$, and set
$$
G_V = \bigcup_{x \in V} C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}).
$$
Then each $G_V$ is open in $X$ with $V \subseteq G_V \subseteq U_V$. Any point $y \in D$ belongs to $G_V$ only if $y \in V$, and any point $z \in M^{\circ}$ lies in at most one annulus $A_{\langle n, k \rangle}$ and belongs to $G_V$ only if $d_n \in V$; in both cases, point-finiteness of $\mathcal{V}_D$ ensures that each point lies in only finitely many $G_V$.

Meanwhile, $M^{\circ}$ is metrizable and hence countably metacompact, so $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ admits a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ in $M^{\circ}$ consisting of sets open in $X$ and disjoint from $D$. The union $\{G_V : V \in \mathcal{V}_D\} \cup \mathcal{V}_{M^{\circ}}$ is a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
