---
name: T₁ submetacompact spaces with countable extent are Lindelöf
kind: implication
hypotheses: [countable-extent, t1, submetacompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.HighLeverage.countableExtent_t1_submetacompact_implies_lindelof
---
## Statement

Every [T₁](../properties/t1.md) [submetacompact](../properties/submetacompact.md) space with [countable extent](../properties/countable-extent.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$ and let $(\mathcal{V}_n)_{n \in \mathbb{N}}$ be a sequence of open refinements of $\mathcal{U}$ such that every point of $X$ lies in finitely many members of some $\mathcal{V}_n$. For each $n \in \mathbb{N}$, let $S_n = \{x \in X : \{V \in \mathcal{V}_n : x \in V\} \text{ is finite}\}$ and choose, by Zorn's lemma, a maximal subset $C_n \subseteq S_n$ such that $|V \cap C_n| \le 1$ for all $V \in \mathcal{V}_n$.

Fix $n \in \mathbb{N}$. Each $x \in C_n$ has a neighbourhood $V \in \mathcal{V}_n$ with $V \cap C_n = \{x\}$, so $C_n$ is discrete. To see that $C_n$ is closed, let $z \in X \setminus C_n$ and pick $V \in \mathcal{V}_n$ containing $z$. Since $|V \cap C_n| \le 1$, either $V$ is disjoint from $C_n$ or $V \cap C_n = \{c\}$ for a single point $c \ne z$; in the latter case, $V \setminus \{c\}$ is an open neighbourhood of $z$ disjoint from $C_n$ because $X$ is T₁. Thus $C_n$ is closed and discrete, hence countable by countable extent.

By maximality of $C_n$ in $S_n$, the family $\mathcal{W}_n = \bigcup_{c \in C_n} \{V \in \mathcal{V}_n : c \in V\}$ covers $S_n$, and it is countable as a countable union of finite families. The union $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ is therefore a countable open refinement of $\mathcal{U}$ covering $\bigcup_{n \in \mathbb{N}} S_n = X$, which yields a countable subcover of $\mathcal{U}$. $\blacksquare$
