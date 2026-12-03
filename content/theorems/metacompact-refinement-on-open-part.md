---
name: Refining the topology on an open metacompact part
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_refinement_on_open_part
concerns:
  properties: [metacompact]
---
## Statement

Let $\tau \subseteq \tau'$ be topologies on a set $X$ such that every subspace of $(X, \tau)$ is [metacompact](../properties/metacompact.md). Suppose $D \subseteq X$ is $\tau'$-open and metacompact in its $\tau'$-subspace topology, and that $\tau$ and $\tau'$ have the same neighbourhoods at every point of $X \setminus D$. Then $(X, \tau')$ is metacompact.

## Proof

Let $\mathcal{U}$ be a $\tau'$-open cover of $X$, and let $O = \bigcup_{U \in \mathcal{U}} \operatorname{int}_\tau(U)$ be the union of the $\tau$-interiors of its members. For every $x \in X \setminus D$, choose $U \in \mathcal{U}$ with $x \in U$; then $U$ is a $\tau'$-neighbourhood of $x$, hence a $\tau$-neighbourhood of $x$, so $x \in \operatorname{int}_\tau(U) \subseteq O$. Thus $X \setminus D \subseteq O$.

The family $\{\operatorname{int}_\tau(U) : U \in \mathcal{U}\}$ is a $\tau$-open cover of $O$. Since $(O, \tau)$ is metacompact, it has a point-finite refinement $\mathcal{V}$ consisting of subsets open in $(O, \tau)$. Because $O$ is $\tau$-open in $X$, every member of $\mathcal{V}$ is $\tau$-open in $X$, and therefore $\tau'$-open in $X$.

Similarly, $\{U \cap D : U \in \mathcal{U}\}$ is a $\tau'$-open cover of $D$. Since $(D, \tau')$ is metacompact, it has a point-finite refinement $\mathcal{W}$ consisting of subsets open in $(D, \tau')$. Because $D$ is $\tau'$-open in $X$, every member of $\mathcal{W}$ is $\tau'$-open in $X$.

The family $\mathcal{V} \cup \mathcal{W}$ consists of $\tau'$-open sets refining $\mathcal{U}$, covers $O \cup D = X$, and is point-finite because every point of $X$ belongs to only finitely many members of $\mathcal{V}$ and finitely many members of $\mathcal{W}$. Hence $(X, \tau')$ is metacompact. $\blacksquare$
