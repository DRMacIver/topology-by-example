---
value: true
status: lean
lean: TopologyByExample.ScatteredOmegaOneNatTail.scatteredSpace
---
Let $S \subseteq X$ be nonempty.

- *Case $S \cap B \ne \emptyset$.* Because $B$ is [scattered](../scattered-omega-one-interval/scattered.md), there exist $p \in S \cap B$ and an open subset $U_0 \subseteq B$ with $p \in U_0$ and $U_0 \cap (S \cap B) = \{p\}$. Because $\iota : B \hookrightarrow X$ is an open embedding, $\iota(U_0)$ is an open neighbourhood of $p$ in $X$ with $\iota(U_0) \cap S = \{p\}$, so $p$ is isolated in $S$.
- *Case $S \cap B = \emptyset$.* Then $S \subseteq \mathbb{N}$ is a nonempty set of natural numbers and therefore has a least element $n_0 \in S$. The set $G_{n_0} = B \cup \{k \in \mathbb{N} : k \le n_0\}$ is an open neighbourhood of $n_0$ in $X$, and by the minimality of $n_0$ we have $G_{n_0} \cap S = \{n_0\}$, so $n_0$ is isolated in $S$.

Hence every nonempty subset of $X$ has an isolated point, so $X$ is scattered. $\blacksquare$
