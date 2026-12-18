---
name: T₁ meta-Lindelöf spaces with countable extent are Lindelöf
kind: implication
hypotheses: [countable-extent, t1, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.HighLeverage.countableExtent_t1_metaLindelof_implies_lindelof
---
## Statement

Every [T₁](../properties/t1.md) [meta-Lindelöf](../properties/meta-lindelof.md) space with [countable extent](../properties/countable-extent.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$ and let $\mathcal{V}$ be a point-countable open refinement of $\mathcal{U}$. By Zorn's lemma, choose a maximal subset $C \subseteq X$ such that $|V \cap C| \le 1$ for every $V \in \mathcal{V}$. Each $x \in C$ lies in some $V \in \mathcal{V}$ with $V \cap C = \{x\}$, so $C$ is discrete. For any $z \in X \setminus C$, choose $V \in \mathcal{V}$ containing $z$; then $V$ meets $C$ in at most one point $c \ne z$, and since $X$ is T₁, $V \setminus \{c\}$ is an open neighbourhood of $z$ disjoint from $C$. Hence $C$ is closed and discrete, so $C$ is countable by countable extent.

By maximality of $C$, every $x \in X$ shares a member of $\mathcal{V}$ with some $c \in C$. The family $\mathcal{W} = \bigcup_{c \in C} \{V \in \mathcal{V} : c \in V\}$ is a countable union of countable families that covers $X$ and refines $\mathcal{U}$. Picking one member of $\mathcal{U}$ containing each member of $\mathcal{W}$ gives a countable subcover of $\mathcal{U}$. $\blacksquare$
