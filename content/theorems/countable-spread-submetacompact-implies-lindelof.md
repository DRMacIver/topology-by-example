---
name: Submetacompact spaces with countable spread are Lindelöf
kind: implication
hypotheses: [countable-spread, submetacompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.HighLeverage.countableSpread_submetacompact_implies_lindelof
---
## Statement

Every [submetacompact](../properties/submetacompact.md) space with [countable spread](../properties/countable-spread.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$. By submetacompactness, there is a sequence $(\mathcal{V}_n)_{n \in \mathbb{N}}$ of open refinements of $\mathcal{U}$ such that every point of $X$ belongs to only finitely many members of some $\mathcal{V}_n$. For each $n \in \mathbb{N}$, set $S_n = \{x \in X : \{V \in \mathcal{V}_n : x \in V\} \text{ is finite}\}$.

Fix $n \in \mathbb{N}$. By Zorn's lemma, choose a maximal subset $C_n \subseteq S_n$ such that $|V \cap C_n| \le 1$ for every $V \in \mathcal{V}_n$. Each $x \in C_n$ belongs to some $V \in \mathcal{V}_n$, and $V \cap C_n = \{x\}$, so $C_n$ is discrete and hence countable by countable spread. For every $x \in S_n$, either $x \in C_n$ or $C_n \cup \{x\}$ fails the condition, so in either case there exist $c \in C_n$ and $V \in \mathcal{V}_n$ with $x, c \in V$. Since $C_n \subseteq S_n$, the family $\mathcal{W}_n = \bigcup_{c \in C_n} \{V \in \mathcal{V}_n : c \in V\}$ is a countable union of finite families, hence countable, and covers $S_n$.

The union $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ is a countable open refinement of $\mathcal{U}$ covering $\bigcup_{n \in \mathbb{N}} S_n = X$. Choosing one member of $\mathcal{U}$ containing each member of $\mathcal{W}$ produces a countable subcover of $\mathcal{U}$. $\blacksquare$
