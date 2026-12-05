---
value: true
status: lean
lean: instance
---
## Proof

Let $S \subseteq Y$ be nonempty. If $S$ contains a point $q(x)$ with $x \notin A$, let $T = \{x \in X \setminus A : q(x) \in S\}$. Since $T$ is nonempty and $X$ is scattered, some $x \in T$ has an open neighbourhood $U$ in $X$ with $U \cap T = \{x\}$. Then $U \setminus A$ is open in $X$ and disjoint from $A$, so $q(U \setminus A)$ is an open neighbourhood of $q(x)$ in $Y$ meeting $S$ only in $q(x)$. Otherwise $S = \{p_0\}$, and $Y$ itself is an open neighbourhood of $p_0$ meeting $S$ only in $p_0$. $\blacksquare$
