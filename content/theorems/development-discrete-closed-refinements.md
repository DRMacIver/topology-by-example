---
name: Discrete closed refinements from a development
kind: general
status: lean
lean: TopologyByExample.Development.exists_discrete_closed_refinement
references:
  - {source: bing-1951-metrization, locator: "Theorem 9, p. 182"}
---
## Statement

A *development* of a space $X$ is a sequence $(\mathcal{D}_n)_{n \in \mathbb{N}}$ of open covers of $X$ such that, for every $x \in X$ and every neighbourhood $U$ of $x$, some $n \in \mathbb{N}$ satisfies
$$\bigcup\{V \in \mathcal{D}_n : x \in V\} \subseteq U.$$
A family $(F_i)_{i \in I}$ of subsets of $X$ is *discrete* if every point of $X$ has an open neighbourhood meeting at most one $F_i$. If $X$ has a development, then for every indexed open cover $(U_i)_{i \in I}$ of $X$ there exist closed subsets $F_{n, i} \subseteq U_i$ ($n \in \mathbb{N}$, $i \in I$) such that each family $(F_{n, i})_{i \in I}$ is discrete and $X = \bigcup_{n \in \mathbb{N}} \bigcup_{i \in I} F_{n, i}$.

## Proof

Choose a well-ordering $<$ on $I$, and for each $n \in \mathbb{N}$ and $i \in I$ define
$$F_{n, i} = \left(X \setminus \bigcup_{j < i} U_j\right) \cap \left(X \setminus \bigcup\{V \in \mathcal{D}_n : V \not\subseteq U_i\}\right).$$
Each $F_{n, i}$ is an intersection of complements of unions of open sets, hence closed. If $x \in F_{n, i}$, choose $V \in \mathcal{D}_n$ containing $x$ (which exists because $\mathcal{D}_n$ covers $X$); by definition of $F_{n, i}$ we cannot have $V \not\subseteq U_i$, so $x \in V \subseteq U_i$. Thus $F_{n, i} \subseteq U_i$.

To see that the sets $F_{n, i}$ cover $X$, let $x \in X$, let $i$ be the least element of $I$ with $x \in U_i$, and choose $n \in \mathbb{N}$ such that $\bigcup\{V \in \mathcal{D}_n : x \in V\} \subseteq U_i$. Then $x \notin \bigcup_{j < i} U_j$ by minimality of $i$, and every $V \in \mathcal{D}_n$ containing $x$ lies in $U_i$, so $x \in F_{n, i}$.

Finally, fix $n \in \mathbb{N}$ and $x \in X$, and choose $V \in \mathcal{D}_n$ with $x \in V$. Suppose $V$ met both $F_{n, i}$ and $F_{n, j}$ with $i < j$. Picking a point $y \in V \cap F_{n, i}$, the definition of $F_{n, i}$ forces $V \subseteq U_i$ (otherwise $y \in V$ would be excluded from $F_{n, i}$). On the other hand, $F_{n, j}$ is disjoint from $U_i$ because $i < j$, contradicting $V \cap F_{n, j} \ne \emptyset$. Hence the open neighbourhood $V$ of $x$ meets at most one member of $(F_{n, i})_{i \in I}$, so the family is discrete. $\blacksquare$
