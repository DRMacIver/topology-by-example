---
name: Composants are countable unions of proper compact connected sets
kind: general
status: lean
lean: TopologyByExample.composant_eq_iUnion
references:
- source: nadler-continuum-theory
  locator: 11.14–11.15, pp. 203–204
---
## Statement

Let $X$ be a compact [second countable](../properties/second-countable.md) Hausdorff space, and let $\mathcal{B}$ be a countable base of nonempty open subsets of $X$. For every $x \in X$, the [composant](composants-dense.md) $C(x)$ equals $\bigcup_{U \in \mathcal{B}} K_U$, where $K_U$ is the connected component of $x$ in $X \setminus U$ if $x \notin U$ and $K_U = \emptyset$ if $x \in U$. Each $K_U$ is a proper compact connected subset of $X$ (counting $\emptyset$ as connected).

## Proof

Fix $x \in X$. For each $U \in \mathcal{B}$, the set $X \setminus U$ is closed in the compact space $X$ and is a proper subset of $X$ because $U$ is nonempty. When $x \notin U$, the connected component $K_U$ of $x$ in $X \setminus U$ is closed in $X \setminus U$, hence closed in $X$ and compact; it is connected, contains $x$, and misses $U$, so it is a proper compact connected subset containing $x$ and therefore $K_U \subseteq C(x)$. When $x \in U$, $K_U = \emptyset$ is a proper compact connected subset of $X$ contained in $C(x)$. Thus $\bigcup_{U \in \mathcal{B}} K_U \subseteq C(x)$.

Conversely, let $K$ be any proper compact connected subset of $X$ containing $x$. Because $X$ is Hausdorff, $K$ is closed in $X$, so $X \setminus K$ is nonempty and open. Since $\mathcal{B}$ is a base for $X$, some $U \in \mathcal{B}$ satisfies $U \subseteq X \setminus K$. Then $K \subseteq X \setminus U$ and $x \in K$, so $x \notin U$ and connectedness of $K$ gives $K \subseteq K_U$. Hence $C(x) \subseteq \bigcup_{U \in \mathcal{B}} K_U$, and equality follows. $\blacksquare$

In particular, because $\mathcal{B}$ is countable and compact subsets of a Hausdorff space are closed, every composant in a compact second countable Hausdorff space is $\sigma$-compact and $F_\sigma$.
