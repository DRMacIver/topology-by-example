---
name: Separable and Metacompact implies lindelof
kind: implication
hypotheses: [separable, metacompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
---
## Statement

Every [separable](../properties/separable.md) [metacompact](../properties/metacompact.md) space is [Lindelöf](../properties/lindelof.md).

## Proof

Let $X$ be a separable metacompact space, let $D \subseteq X$ be countable and dense, and let $\mathcal{U}$ be an open cover of $X$. By metacompactness, $\mathcal{U}$ has a point-finite open refinement $\mathcal{V}$.

Every nonempty member $V \in \mathcal{V}$ is a nonempty open set and therefore meets $D$. Consequently the collection $\mathcal{V}^+$ of nonempty members of $\mathcal{V}$ satisfies
$$\mathcal{V}^+ = \bigcup_{d \in D} \{V \in \mathcal{V} : d \in V\}.$$
Each set $\{V \in \mathcal{V} : d \in V\}$ is finite by point-finiteness, so $\mathcal{V}^+$ is countable as a countable union of finite sets. For each $V \in \mathcal{V}^+$, choose $U_V \in \mathcal{U}$ with $V \subseteq U_V$; then $\{U_V : V \in \mathcal{V}^+\}$ is a countable subcover of $\mathcal{U}$. $\blacksquare$
