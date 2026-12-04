---
value: true
status: lean
lean: instance
---
## Proof

Let $S \subseteq Y'$ be nonempty. If $S$ contains a point $q'(x)$ with $x \notin A \cup B$, let $T = \{x \in X \setminus (A \cup B) : q'(x) \in S\}$. Because $T$ is nonempty and $X$ is scattered, some $x \in T$ has an open neighbourhood $U$ in $X$ with $U \cap T = \{x\}$. Then $U \setminus (A \cup B)$ is open in $X$ and disjoint from $A \cup B$, hence $q'$-saturated, so $q'(U \setminus (A \cup B))$ is an open neighbourhood of $q'(x)$ in $Y'$ meeting $S$ only in $q'(x)$. Otherwise $S \subseteq \{p_A, p_B\}$. By normality of $X$, choose disjoint open sets $U \supseteq A$ and $V \supseteq B$; both are $q'$-saturated, so $q'(U)$ and $q'(V)$ are disjoint open neighbourhoods of $p_A$ and $p_B$ in $Y'$. Whichever of $p_A, p_B$ lies in $S$ is therefore isolated in $S$. $\blacksquare$
