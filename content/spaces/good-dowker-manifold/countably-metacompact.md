---
value: false
status: lean
lean: TopologyByExample.GoodManifold.not_countablyMetacompactSpace
lean_proof: by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace
  required_pos_club_2d_guessing_2d_star
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11
---
## Proof

Put $O = \{o_\alpha : 0 < \alpha < \omega_1\}$ with the subspace topology from $X$, and write $O_n = \{o_\alpha : \ell(\alpha) = n\}$ for each $n \in \mathbb{N}$.

*The origin set $O$ is closed in $X$.* At each positive stage $\alpha$, the earlier origins outside the slit-attachment neighbourhood $U$ form a closed set fixed by the attaching map. Inside $U$, the earlier origins are precisely the union of the compact origin traces of the chosen compact neighbourhoods, and these traces together with the new origin $o_\alpha$ form a compact subset because every neighbourhood of $o_\alpha$ contains all sufficiently late traces. By induction, the set of origins in $X_\alpha$ is closed in $X_\alpha$ for every $\alpha < \omega_1$. Since $X$ has the coherent topology of the open stages $X_\alpha$, $O$ is closed in $X$.

By construction, every origin $o_\alpha$ has a neighbourhood in $O$ whose only other origins have level strictly less than $\ell(\alpha)$. Moreover, at a nonzero limit ordinal $\alpha$, every neighbourhood of $o_\alpha$ contains $o_{r_\alpha(j+1)}$ for all sufficiently large $j$ satisfying $\ell(r_\alpha(j + 1)) + 1 = \ell(\alpha)$.

*Uncountability propagates to higher levels.* Suppose $F$ is closed in $O$ and $F \cap O_n$ is uncountable. By club guessing, there is a club $C \subseteq \omega_1$ such that for every nonzero limit ordinal $\alpha \in C$, the ladder $R_\alpha$ meets $\{\beta : o_\beta \in F \cap O_n\}$ cofinally. For every limit ordinal $\alpha \in C \cap S_{n+1}$, the ladder-convergence property puts $o_\alpha \in \overline{F} = F$. Since $C \cap S_{n+1}$ is stationary and hence uncountable (and the limit ordinals form a club), $F \cap O_{n+1}$ is uncountable. Repeating this step propagates uncountability to $F \cap O_m$ for every $m \ge n$.

Consequently, any closed subset of $O$ contained in finitely many levels $\bigcup_{m < n} O_m$ is countable, since otherwise it would meet some level $O_m$ ($m < n$) uncountably and propagation would force it to meet $O_n$. The same propagation shows that any two uncountable closed subsets $F, G \subseteq O$ intersect: propagate both to a common level $k$, obtain clubs $C_F, C_G$ from club guessing on the indices of $F \cap O_k$ and $G \cap O_k$, and pick a limit ordinal $\alpha \in C_F \cap C_G \cap S_{k+1}$; then $o_\alpha \in F \cap G$.

*Failure of countable metacompactness.* For each $n \in \mathbb{N}$, set
$$
F_n = \bigcup_{m \ge n} O_m.
$$
Because every origin in $O \setminus F_n$ has a neighbourhood meeting only origins of level strictly less than $n$, each $F_n$ is closed in $O$. The sequence $(F_n)_{n \in \mathbb{N}}$ is decreasing with empty intersection. For any open sets $U_n \supseteq F_n$ in $O$, the complement $O \setminus U_n$ is closed in $O$ and contained in $\bigcup_{m < n} O_m$, so $O \setminus U_n$ is countable. Because $O$ is uncountable, $\bigcup_{n \in \mathbb{N}} (O \setminus U_n) \ne O$, and hence $\bigcap_{n \in \mathbb{N}} U_n \ne \emptyset$. This contradicts the [decreasing-closed-set consequence of countable metacompactness](../../theorems/countably-metacompact-decreasing-closed-sets.md), so $O$ is not countably metacompact.

Since [countable metacompactness passes to closed subspaces](../../theorems/closed-subspace-countably-metacompact.md) and $O$ is closed in $X$, the space $X$ is not countably metacompact. $\blacksquare$
