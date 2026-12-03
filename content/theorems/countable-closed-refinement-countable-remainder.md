---
name: A countable closed refinement with a countable remainder
kind: general
status: lean
lean: TopologyByExample.pointFinite_refinement_of_countable_closed_refinement_countable_remainder
concerns:
  properties: [t1, metacompact]
---
## Statement

Let $\{U_i : i \in I\}$ be a countable open cover of a [T₁](../properties/t1.md) space $X$. Suppose there are closed sets $F_{i, n} \subseteq U_i$, for $i \in I$ and $n \in \mathbb{N}$, whose union misses only countably many points of $X$. Then $\{U_i : i \in I\}$ has a [point-finite](../properties/metacompact.md) open refinement.

## Proof

If $X$ is empty, the empty family is a point-finite open refinement. Otherwise, let $R = X \setminus \bigcup_{i \in I} \bigcup_{n \in \mathbb{N}} F_{i, n}$, which is countable. Because $X$ is T₁, each singleton $\{x\}$ for $x \in R$ is closed, and since $\{U_i : i \in I\}$ covers $X$ we may pick $i(x) \in I$ with $\{x\} \subseteq U_{i(x)}$. Combining all pairs $(F_{i, n}, U_i)$ for $(i, n) \in I \times \mathbb{N}$ with all pairs $(\{x\}, U_{i(x)})$ for $x \in R$ gives a countable family of pairs $(A, B)$ with $A$ closed, $B \in \{U_i : i \in I\}$, $A \subseteq B$, and $\bigcup A = X$.

Because $X$ is nonempty, this family is nonempty and countable, so we may enumerate it (with repetitions if finite) as $(A_j, B_j)_{j \in \mathbb{N}}$. For each $j \in \mathbb{N}$, define
$$V_j = B_j \setminus \bigcup_{k < j} A_k.$$
Each $V_j$ is open (being an open set minus a finite union of closed sets) and satisfies $V_j \subseteq B_j \in \{U_i : i \in I\}$. Given any $x \in X$, let $j_0$ be the least index with $x \in A_{j_0}$. Then $x \in A_{j_0} \subseteq B_{j_0}$ and $x \notin A_k$ for all $k < j_0$, so $x \in V_{j_0}$. Moreover, for every $j > j_0$ we have $x \in A_{j_0} \subseteq \bigcup_{k < j} A_k$ and hence $x \notin V_j$. Thus $\{V_j : j \in \mathbb{N}\}$ is a point-finite open refinement of $\{U_i : i \in I\}$. $\blacksquare$
