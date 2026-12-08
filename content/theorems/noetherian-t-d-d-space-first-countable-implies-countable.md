---
name: "Noetherian $T_D$ d-spaces that are first-countable are countable"
kind: implication
hypotheses: [noetherian, t-d, d-space, first-countable]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_noetherian_of_tdSpace_of_dSpace_of_firstCountable
---
## Statement

Every [Noetherian](../properties/noetherian.md) [$T_D$](../properties/t-d.md) [first countable](../properties/first-countable.md) [d-space](../properties/d-space.md) is [countable](../properties/countable.md).

## Proof

Suppose $X$ is uncountable and let $F \subseteq X$ be a minimal uncountable closed subset. For any $x \in F$, take a countable open neighbourhood base $\{U_n : n \in \mathbb{N}\}$ at $x$. Each $F \setminus U_n$ is a proper closed subset of $F$ and hence countable, so $F \cap \bigcap_n U_n$ is uncountable and contains a point $y \ne x$ with $x \le y$ in the specialisation order. Iterating produces a strictly ascending sequence $x_0 < x_1 < \dots$ in $F$. By the d-space property this chain has a convergent supremum $s$, and by the $T_D$ property $\{s\} = U \cap V$ with $U$ open and $V$ closed. Then $x_n \in \overline{\{s\}} \subseteq V$ for all $n$, while convergence gives $x_n \in U$ for some $n$, forcing $x_n = s$ and contradicting $x_n < x_{n+1} \le s$. $\blacksquare$
