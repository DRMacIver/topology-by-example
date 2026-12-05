---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerFranklinPower.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerFranklinPower.countablyMetacompactSpace required_pos_ch
---
## Proof

Let $\mathcal{U}$ be a countable open cover of $X = M^{\circ} \sqcup D$. Because $D$ is sequentially compact, it is countably compact, hence countably paracompact (by [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md)) and therefore countably metacompact. Thus $\{U \cap D : U \in \mathcal{U}\}$ admits a point-finite open refinement $\mathcal{V}_D$ covering $D$. For each $V \in \mathcal{V}_D$, pick $U_V \in \mathcal{U}$ with $V \subseteq U_V$, and for each $x \in V$ choose a collar $C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}) \subseteq U_V$ with $x \in W_{V, x} \subseteq V$; set $G_V = \bigcup_{x \in V} C(W_{V, x}, \varepsilon_{V, x}, s_{V, x})$. Each $G_V$ is open in $X$ with $V \subseteq G_V \subseteq U_V$. Because each point of $M^{\circ}$ lies in at most one annulus $A_{\langle n, k \rangle}$ (and belongs to $G_V$ only when $d_n \in V$) while each $y \in D$ belongs to $G_V$ only when $y \in V$, the family $\{G_V : V \in \mathcal{V}_D\}$ is point-finite in $X$.

Because $M^{\circ}$ is metrizable and hence countably metacompact, $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ admits a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ covering $M^{\circ}$. The union $\{G_V : V \in \mathcal{V}_D\} \cup \mathcal{V}_{M^{\circ}}$ is a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
