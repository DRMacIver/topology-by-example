---
value: true
status: lean
lean: TopologyByExample.MillerTwoLimitMadPsi.countablyMetacompactSpace
lean_proof: TopologyByExample.MillerTwoLimitMadPsi.countablyMetacompactSpace required_pos_ch
---
## Proof

The convergent sequence with two limits $T$ is countable and T₁, hence countably metacompact, and the Mrówka–Isbell space $\Psi$ is countably metacompact. Therefore their topological sum $D = T \sqcup \Psi$ is countably metacompact.

Let $\{U_n : n \in \mathbb{N}\}$ be a countable open cover of $X$. Since $D$ is closed and countably metacompact, the trace $\{U_n \cap D\}$ admits a point-finite open refinement in $D$, which expands via collars to open subsets $V_n \subseteq U_n$ covering $D$ such that every point of $D$ lies in only finitely many $V_n$. On the open metrizable subspace $M^{\circ} = X \setminus D$, each point $z \in M^{\circ}$ lies in at most one annulus collar around a given centre, and removing a closed subset of $M^{\circ}$ that is contained in $\bigcup_n V_n$ leaves a metrizable (hence paracompact) part whose cover refines to a locally finite open family inside $M^{\circ}$. Combining the two families yields a point-finite open refinement of $\{U_n\}$ covering $X$. $\blacksquare$
