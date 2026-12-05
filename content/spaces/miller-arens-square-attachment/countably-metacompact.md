---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerArensSquare.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerArensSquare.countablyMetacompactSpace required_pos_ch
---
## Proof

Because $D$ is countable and $T_1$, it is metacompact (by [countable T₁ spaces are metacompact](../../theorems/countable-t1-implies-metacompact.md)) and hence countably metacompact. Given any countable open cover $\mathcal{U}$ of $X = M^{\circ} \sqcup D$, take a point-finite open refinement $\mathcal{V}_D$ of $\{U \cap D : U \in \mathcal{U}\}$ covering $D$. For each $V \in \mathcal{V}_D$, choose $U_V \in \mathcal{U}$ with $V \subseteq U_V$, and for each $x \in V$ pick a collar $C(W_{V, x}, \varepsilon_{V, x}, s_{V, x}) \subseteq U_V$ with $x \in W_{V, x} \subseteq V$; set $G_V = \bigcup_{x \in V} C(W_{V, x}, \varepsilon_{V, x}, s_{V, x})$. Each $G_V$ is open in $X$ with $V \subseteq G_V \subseteq U_V$, and because each $z \in M^{\circ}$ lies in at most one annulus $A_{\langle n, k \rangle}$ (and belongs to $G_V$ only when $d_n \in V$), the family $\{G_V : V \in \mathcal{V}_D\}$ is point-finite in $X$.

Adjoining a point-finite open refinement $\mathcal{V}_{M^{\circ}}$ of $\{U \cap M^{\circ} : U \in \mathcal{U}\}$ covering the metrizable open subspace $M^{\circ}$ yields a point-finite open refinement of $\mathcal{U}$ covering $X$. $\blacksquare$
