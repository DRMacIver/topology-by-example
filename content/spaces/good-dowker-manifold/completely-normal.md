---
value: false
status: lean
lean: TopologyByExample.GoodManifold.not_completelyNormalSpace
lean_proof: by exact TopologyByExample.GoodManifold.not_completelyNormalSpace required_pos_club_2d_guessing_2d_star
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11
---
## Proof

Let $O = \{o_\alpha : 0 < \alpha < \omega_1\}$ and $O_n = \{o_\alpha : \ell(\alpha) = n\}$ be the origin subspace and its level partition from the proof of [failure of countable metacompactness](countably-metacompact.md). Since every stationary subset of $\omega_1$ can be partitioned into two disjoint stationary subsets, choose disjoint stationary sets $H, K \subseteq S_1 \setminus \{0\}$. Set $A_H = \{o_\alpha : \alpha \in H\}$ and $A_K = \{o_\alpha : \alpha \in K\}$. Because every origin in $O_1$ has a neighbourhood in $O$ meeting $O_1$ only at itself, $A_H$ and $A_K$ are separated subsets of $O$ (neither meets the closure of the other).

Let $U$ be an open subset of $O$ containing $A_H$, and put $A = \{\beta < \omega_1 : o_\beta \in U \cap O_0\}$. We show that $A$ is uncountable. Suppose instead that $A$ were countable, hence bounded below some $\gamma < \omega_1$. Applying club guessing to the uncountable set $S_0 \setminus \{0\}$ yields a club of nonzero limit ordinals whose ladders meet $S_0 \setminus \{0\}$ cofinally. Since $H$ is stationary, there is a limit ordinal $\alpha \in H$ in this club with $\alpha > \gamma$. Because $U$ is a neighbourhood of $o_\alpha$ and $\ell(\alpha) = 1$, the ladder-convergence property forces $U$ to contain $o_\beta$ for some $\beta \in R_\alpha \cap S_0$ with $\beta > \gamma$, contradicting the choice of $\gamma$. Hence $A$ is uncountable.

Now apply club guessing to the uncountable set $A$, and choose a nonzero limit ordinal $\alpha \in K$ in the resulting club. The ladder $R_\alpha$ meets $A$ cofinally, and $\ell(\alpha) = 1$ while every element of $A$ has level $0$, so every neighbourhood of $o_\alpha$ in $O$ meets $U \cap O_0$. Consequently every open set $V \subseteq O$ containing $A_K$ intersects $U$.

Thus the separated sets $A_H$ and $A_K$ have no disjoint open neighbourhoods in $O$, so $O$ is not completely normal. Since [complete normality passes to subspaces](../../theorems/subspace-completely-normal.md), $X$ is not completely normal. $\blacksquare$
