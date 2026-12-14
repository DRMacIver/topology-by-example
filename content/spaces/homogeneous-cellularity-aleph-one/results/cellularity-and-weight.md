---
name: Cellularity $\aleph_1$ and weight $2^{\aleph_1}$
status: lean
lean: TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.topCellularity_eq_and_topWeight_eq
order: 1
---
## Statement

The cellularity of $X$ is $\aleph_1$ and its weight is $2^{\aleph_1}$.

## Proof

*Cellularity at least $\aleph_1$.* Fix a level-0 row $r$ whose gating formulas are all true. For $i \in \kappa$ the sets $\{x \in X : x(r) = i\}$ are clopen and pairwise disjoint, and each is nonempty: it contains the point that is $i$ at $r$ and blank elsewhere.

*Cellularity at most $\aleph_1$.* Call a finite set $F$ of rows *closed at $x$* if, whenever $r \in F$ and $x(r) = i \in \kappa$, every row occurring in $\varphi_{r,i}$ lies in $F$. Since each formula mentions finitely many rows of lower level, every finite set of rows lies in a finite set closed at $x$. Let $U$ be a nonempty open set. Choose $x \in U$ and a finite set $F$ of rows, closed at $x$, such that every point of $X$ agreeing with $x$ on $F$ lies in $U$. Suppose that $\aleph_2$ pairwise disjoint nonempty open sets $U_j$ are given, with such $x_j$ and $F_j$. By the $\Delta$-system lemma for the regular cardinal $\aleph_2$, there are $\aleph_2$ indices $j$ whose sets $F_j$ pairwise meet in a common finite set $\Delta$. There are only $\aleph_1^{|\Delta|} = \aleph_1$ functions from $\Delta$ to $B_\kappa$, so two of these indices, $j \ne k$, have $x_j$ and $x_k$ agreeing on $\Delta$. Define $y$ to be $x_j$ on $F_j$, $x_k$ on $F_k$ and blank elsewhere; this is consistent on $F_j \cap F_k = \Delta$. Then $y \in X$: at a blank row there is nothing to check, and at a row $r \in F_j$ with $y(r) = i$ the formula $\varphi_{r,i}$ mentions only rows of $F_j$, where $y$ agrees with $x_j$, so it holds at $y$ as it does at $x_j$; likewise for $F_k$. So $y \in U_j \cap U_k$, a contradiction.

*Weight at most $2^{\aleph_1}$.* The space $B_\kappa$ has a base of $\aleph_1$ sets: the singletons of $\kappa$ and the sets containing blank with finite complement. The sets of points of $X$ whose values at finitely many rows lie in prescribed members of this base form a base of $X$. There are $2^{\aleph_1}$ rows, so this base has cardinality at most $2^{\aleph_1}$.

*Weight at least $2^{\aleph_1}$.* The $2^{\aleph_1}$ copies $r_c$ of a single level-0 row whose gating formulas are all true give $2^{\aleph_1}$ distinct clopen sets $\{x : x(r_c) = i\}$ for a fixed $i$; the point that is $i$ at $r_c$ and blank elsewhere lies in one of them only. Let $\mathcal{B}$ be a base. Each of these sets is closed in the compact space $X$, hence compact, hence a finite union of members of $\mathcal{B}$. So $2^{\aleph_1}$ is at most the number of finite subsets of $\mathcal{B}$. This forces $\mathcal{B}$ to be infinite, and then that number is $|\mathcal{B}|$. $\blacksquare$
