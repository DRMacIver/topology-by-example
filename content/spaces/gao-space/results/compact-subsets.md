---
name: Compact subsets
order: 20
status: lean
lean: TopologyByExample.Gao.isCompact_iff_bddBelow
references:
  - {source: gao-2024, locator: Remark 2}
---
## Statement

A subset $A \subseteq X$ is compact if and only if the lengths of the words in $A$ are bounded below.

## Proof

*Compact implies bounded below.* If $A = \emptyset$, the condition holds vacuously. Suppose $A$ is nonempty and compact. The open sets $X \setminus K_n$ ($n \in \mathbb{Z}$) cover $X$, since a word of length $m$ belongs to $X \setminus K_{m-1}$. By compactness, finitely many sets $X \setminus K_{n_1}, \dots, X \setminus K_{n_r}$ cover $A$, so every word in $A$ has length strictly greater than $\min(n_1, \dots, n_r)$.

*Bounded below implies compact.* If $A = \emptyset$, then $A$ is compact. Suppose $A$ is nonempty and the lengths of its words are bounded below. Since lengths are integers, $A$ contains a word $x$ of least length $m$. Let $\mathcal{U}$ be an open cover of $A$, and choose $U \in \mathcal{U}$ containing $x$. Then $U$ contains a basic open neighbourhood
$$B = X \setminus \Bigl(\bigcup_{i=1}^{p} T_{y_i} \cup \bigcup_{j=1}^{q} K_{n_j}\Bigr)$$
of $x$. For each $j$, since $x \in B$, we have $x \notin K_{n_j}$ and hence $m > n_j$; every word in $A$ has length at least $m > n_j$, so $A$ is disjoint from $K_{n_j}$. For each $i$, every word in $A \cap T_{y_i}$ has length between $m$ and the length of $y_i$, and $y_i$ has at most one truncation of each length, so $A \cap T_{y_i}$ is finite. Consequently $A \setminus B$ is finite, so finitely many additional members of $\mathcal{U}$ cover $A \setminus B$ and yield a finite subcover of $A$. $\blacksquare$
