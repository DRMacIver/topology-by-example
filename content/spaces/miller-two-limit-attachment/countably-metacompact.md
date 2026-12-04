---
value: true
status: lean
lean: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.countablyMetacompactSpace
lean_proof: TopologyByExample.T1NonLocallyConnectedBiconnected.MillerTwoLimit.countablyMetacompactSpace required_pos_ch
---
## Proof

Because $D$ is countable and $T_1$, it is metacompact (by [countable T₁ spaces are metacompact](../../theorems/countable-t1-implies-metacompact.md)) and hence countably metacompact. Given a countable open cover $\{U_n : n \in \mathbb{N}\}$ of $X$, take a point-finite open refinement of $\{U_n \cap D : n \in \mathbb{N}\}$ covering $D$ and group its members by the index $n$ to obtain open sets $G_n \subseteq U_n \cap D$ covering $D$ such that every point of $D$ belongs to only finitely many $G_n$.

For each $n \in \mathbb{N}$, set $L_n = U_n \cap C(G_n, \frac{1}{n + 1}, 1)$. Each $L_n$ is open in $X$ and contained in $U_n$; every point of $D$ lies in only finitely many $L_n$ by the point-finiteness of $(G_n)$, and every $z \in M^{\circ}$ lies in $L_n$ only when $d(z, p_0) < \frac{1}{n + 1}$, which holds for only finitely many $n$. Adjoining a point-finite open refinement of $\{U_n \cap M^{\circ} : n \in \mathbb{N}\}$ covering the metrizable open subspace $M^{\circ}$ produces a point-finite open refinement of $\{U_n\}$ covering $X$. $\blacksquare$
