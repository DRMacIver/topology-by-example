---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamSorgenfrey.paracompactSpace
---
## Proof

The Sorgenfrey line $B$ is regular and [Lindelöf](../sorgenfrey-line/lindelof.md), hence [paracompact](../../theorems/regular-lindelof-implies-paracompact.md), and it is Hausdorff. Let $\mathcal U$ be an open cover of $X$. In the metric space $Y$ choose open sets $E_p\ni p$, $p\in P$, whose closures form a discrete family and meet $P$ only in $p$.

*Covering $B$.* Each $b\in B$ has a neighbourhood $\bigcup_{e\in V_b}c_e(U_b)$ inside a member of $\mathcal U$, with $p_0\in U_b\subseteq E_{p_0}$. Take a locally finite open refinement $(W_j)$ of $(V_b)$, with $W_j\subseteq V_{b(j)}$, and shrink it to an open cover $(W'_j)$ of $B$ with $\overline{W'_j}\subseteq W_j$. Take open $U'_j\ni p_0$ with $\overline{U'_j}\subseteq U_{b(j)}$, and put $G_j=\bigcup_{e\in W_j}c_e(U_{b(j)})$ and $G'_j=\bigcup_{e\in W'_j}c_e(U'_j)$. Then the closure of $G'_j$ lies in $G_j$, the family $(G_j)$ is locally finite, and each $G_j$ lies in a member of $\mathcal U$.

*Covering $D$.* For $d\in D$ choose open $U_d,U'_d$ with $d\in U'_d$, $\overline{U'_d}\subseteq U_d\subseteq E_d$, such that $H_d=\bigcup_{e\in B}c_e(U_d)$ lies in a member of $\mathcal U$, and let $H'_d=\bigcup_{e\in B}c_e(U'_d)$. The closure of $H'_d$ lies in $H_d$, and the family $(H_d)$ is discrete, because $H_d\subseteq\pi^{-1}(E_d)$.

*The rest.* The open set $A=\bigcup_jG'_j\cup\bigcup_{d\in D}H'_d$ contains $B\cup D$, and by local finiteness its closure lies in $\bigcup_jG_j\cup\bigcup_dH_d$. For each $b\in B$ take a locally finite open cover $(w_{b,U})_{U\in\mathcal U}$ of $Y$ with $w_{b,U}\subseteq c_b^{-1}(U)$, and let $R_U=\bigcup_{b\in B}c_b(w_{b,U}\setminus c_b^{-1}(\overline A))$. The sets removed contain $P$, so each $R_U$ is open and lies in $U$. The family $(R_U)$ is locally finite: $A$ misses every $R_U$, and near a point of $c_b(Y\setminus P)$ only the sets $w_{b,U}$ matter. The families $(G_j)$, $(H_d)$ and $(R_U)$ together form a locally finite open refinement of $\mathcal U$. So $X$ is paracompact. $\blacksquare$
