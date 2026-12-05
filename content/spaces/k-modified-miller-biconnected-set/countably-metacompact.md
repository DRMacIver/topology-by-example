---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.KModifiedMiller.countablyMetacompactSpace
lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.countablyMetacompactSpace required_pos_ch
---
## Proof

We show that $M_K \setminus \{p_0\}$ is homeomorphic to $M \setminus \{p_0\}$. The identity map from $M_K \setminus \{p_0\}$ to $M \setminus \{p_0\}$ is a continuous bijection. Conversely, because $c_n \to p_0$ in $M$, the set $K \cup \{p_0\}$ is compact and hence closed in the Hausdorff space $M$. For every open set $U = V \cup (W \setminus K)$ of $M_K$, its trace on $M \setminus \{p_0\}$ equals $(V \cup (W \setminus (K \cup \{p_0\}))) \cap (M \setminus \{p_0\})$, which is open in $M \setminus \{p_0\}$. Thus the two topologies coincide on $M \setminus \{p_0\}$.

Since $M$ is metrizable, $M \setminus \{p_0\}$ is metrizable and hence countably metacompact. Because $M_K$ is Hausdorff, $\{p_0\}$ is closed and compact (hence countably compact) in $M_K$ with countably metacompact open complement $M_K \setminus \{p_0\}$. Given any countable open cover $\mathcal{U}$ of $M_K$, choose one $U_0 \in \mathcal{U}$ containing $p_0$, take a point-finite open refinement $\mathcal{V}$ of $\{U \cap (M_K \setminus \{p_0\}) : U \in \mathcal{U}\}$ covering the open subspace $M_K \setminus \{p_0\}$, and adjoin $U_0$ to $\mathcal{V}$. The resulting family is a point-finite open refinement of $\mathcal{U}$ covering $M_K$. $\blacksquare$
