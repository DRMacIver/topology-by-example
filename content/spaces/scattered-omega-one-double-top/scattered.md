---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneDoubleTop.scatteredSpace
---
Let $S \subseteq X$ be nonempty.

- *Case $S \cap B \ne \emptyset$.* Because $B$ is [scattered](../scattered-omega-one-interval/scattered.md), there are a point $p \in S \cap B$ and an open subset $U \subseteq B$ such that $U \cap (S \cap B) = \{p\}$. Viewed as a subset of $X$, the set $U$ contains neither $\infty_0$ nor $\infty_1$ and satisfies $U \cap B = U$, so $U$ is open in $X$ and $U \cap S = \{p\}$.
- *Case $S \cap B = \emptyset$.* Then $S \subseteq \{\infty_0, \infty_1\}$; choose $\infty_i \in S$. The set $U = \{\infty_i\} \cup B$ is open in $X$ (since $U \cap B = B$ and $V = I$ witnesses openness at $\infty_i$) and satisfies $U \cap S = \{\infty_i\}$.

In either case $S$ has an isolated point, so $X$ is scattered. $\blacksquare$
