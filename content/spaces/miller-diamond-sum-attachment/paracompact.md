---
value: false
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_paracompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerDiamondSum.not_paracompactSpace required_pos_diamond
---
## Proof

The space $Y$ embeds as a closed subspace of $D = K \sqcup Y$ and therefore as a closed subspace of $X$. By [closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md), it suffices to show that $Y$ is not paracompact.

Suppose for contradiction that $Y$ is paracompact. The family $\mathcal{U} = \{P_{<\alpha} : \alpha < \omega_1\}$ is an open cover of $Y$, so it admits a locally finite open refinement $\mathcal{V}$. Let $E \subseteq Y$ be a countable dense subset of $Y$. Every nonempty $V \in \mathcal{V}$ meets $E$, and by local finiteness each $e \in E$ belongs to only finitely many members of $\mathcal{V}$; therefore the subfamily $\mathcal{V}' = \{V \in \mathcal{V} : V \ne \emptyset\}$ is countable. For each $V \in \mathcal{V}'$, pick $\alpha_V < \omega_1$ with $V \subseteq P_{<\alpha_V}$. Choosing $\beta < \omega_1$ strictly above every $\alpha_V$ ($V \in \mathcal{V}'$), the point $(\beta, \beta, 0) \in Y$ lies in no member of $\mathcal{V}$, contradicting that $\mathcal{V}$ covers $Y$. Thus $Y$ is not paracompact, and neither is $X$. $\blacksquare$
