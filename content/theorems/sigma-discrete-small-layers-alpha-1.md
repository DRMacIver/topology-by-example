---
name: '$\alpha_1$ from discrete subspaces smaller than $\mathfrak b$ in $\sigma$-discrete Hausdorff spaces'
kind: general
concerns:
  properties: [t2, sigma-discrete, alpha-1]
status: lean
lean: TopologyByExample.Alpha.one_of_small_layers
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) space.
Call $V\subseteq X$ *relatively compact* if every open cover of $X$
has a finite subfamily covering $V$. Suppose that

* for every countable relatively compact $C\subseteq X$, every discrete
  subspace of $\overline C$ has cardinality less than the
  [bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$,
* for each $x\in X$ there is a relatively compact $V$ such that whenever
  every neighbourhood of $x$ misses only finitely many points of $S$,
  so does $V$.

Then $X$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $(S_n)_{n\in\mathbb N}$ be countably infinite sets converging to $x$.
Choose $V$ as in the second condition, put $C=V\cap\bigcup_n S_n$ and
fix an injection $c:C\to\mathbb N$. We shall discard finitely many
points from each $S_n$ so that every point other than $x$ has a
neighbourhood meeting the remaining set in only finitely many points.

*Choosing a bound.* For each $y\in\overline C\setminus\{x\}$ take an
open neighbourhood $U_y$ disjoint from some neighbourhood of $x$.
Then $S_n\cap U_y$ is finite for each $n$. Choose $b_y(n)$ bounding
the numbers $c(z)$ for $z\in C\cap S_n\cap U_y$.

Cover $\overline C\setminus\{x\}$ by countably many discrete subspaces
$D_j$. Since $C\subseteq V$ is relatively compact, each $D_j$ has
size below $\mathfrak b$. Thus there is a function $g_j:\mathbb N\to
\mathbb N$ eventually dominating every $b_y$ for $y\in D_j$.
The function $g(n)=\max_{j\le n}g_j(n)$ eventually dominates every $b_y$.

*The convergent set.* Put
$$
A=\bigcup_n\{z\in S_n\cap V:c(z)>g(n)\}.
$$
This set contains all but finitely many points of each $S_n$ since
$V$ does and $c$ is injective. In particular $A$ is countably infinite.
For $y\in\overline C\setminus\{x\}$ only finitely many indices can
contribute points to $A\cap U_y$, and each contributes finitely many.

For any open neighbourhood $W$ of $x$, the sets $W$, $X\setminus
\overline C$ and all the $U_y$ cover $X$. Finitely many suffice to
cover $V$. Since $A\subseteq C\subseteq V$, it follows that
$A\setminus W$ is finite. $\blacksquare$
