---
name: Meta-Lindelöf spaces with countable spread are Lindelöf
kind: implication
hypotheses: [countable-spread, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.HighLeverage.countableSpread_metaLindelof_implies_lindelof
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space with [countable spread](../properties/countable-spread.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$ and let $\mathcal{V}$ be a point-countable open refinement of $\mathcal{U}$. By Zorn's lemma, choose a maximal subset $C \subseteq X$ such that $|V \cap C| \le 1$ for every $V \in \mathcal{V}$. For each $x \in C$, any member $V \in \mathcal{V}$ containing $x$ satisfies $V \cap C = \{x\}$, so $C$ is discrete and therefore countable by countable spread.

By maximality of $C$, every point $x \in X$ shares a member of $\mathcal{V}$ with some point of $C$. Hence $\mathcal{W} = \bigcup_{c \in C} \{V \in \mathcal{V} : c \in V\}$ covers $X$. Since $C$ is countable and $\mathcal{V}$ is point-countable, $\mathcal{W}$ is a countable open refinement of $\mathcal{U}$. Selecting one member of $\mathcal{U}$ containing each member of $\mathcal{W}$ yields a countable subcover of $\mathcal{U}$. $\blacksquare$
