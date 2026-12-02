---
name: Discrete closed refinements from a development
kind: general
status: lean
lean: TopologyByExample.Development.exists_discrete_closed_refinement
references:
  - {source: bing-1951-metrization, locator: "Theorem 9, p. 182"}
---
## Statement

A *development* is a sequence $(\mathcal D_n)_{n\in\mathbb N}$ of open
covers such that, for every point $x$ and neighbourhood $U$ of $x$, some
$n$ satisfies
$$\bigcup\{V\in\mathcal D_n:x\in V\}\subseteq U.$$
If $X$ has a development, every indexed open cover $(U_i)_{i\in I}$
admits closed sets $F_{n,i}\subseteq U_i$ such that each family
$(F_{n,i})_{i\in I}$ is discrete and $X=\bigcup_{n,i}F_{n,i}$.

## Proof

Well order $I$ and define
$$F_{n,i}=\left(X\setminus\bigcup_{j<i}U_j\right)
\cap\left(X\setminus\bigcup\{V\in\mathcal D_n:V\nsubseteq U_i\}\right).$$
These sets are closed. If $x\in F_{n,i}$, every member of $\mathcal D_n$
containing $x$ lies in $U_i$, so $x\in U_i$. Conversely, assign each
$x$ to the first $U_i$ containing it and choose a development stage whose
star at $x$ lies in $U_i$. Then $x\in F_{n,i}$.

Fix $n$ and a point $x$, and choose $V\in\mathcal D_n$ containing $x$.
If $V$ met both $F_{n,i}$ and $F_{n,j}$ with $i<j$, meeting $F_{n,i}$
would imply $V\subseteq U_i$. But $F_{n,j}$ misses $U_i$, a contradiction.
Thus $V$ meets at most one member of the family.
$\blacksquare$
