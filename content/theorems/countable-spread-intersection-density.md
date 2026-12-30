---
name: A density bound from countable intersections of relatively open sets
kind: general
concerns:
  properties: [countable-spread, density-at-most-c]
status: lean
lean: TopologyByExample.SpreadDensity.of_countable_intersections
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md).
Suppose that whenever $S\subseteq X$ is nonempty and every sequence of
nonempty relatively open subsets of $S$ has nonempty intersection, there
is a point $x\in X$ with $S\subseteq\overline{\{x\}}$.
Then $X$ has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

If $X$ is empty, take the empty dense set. Otherwise fix $x_0\in X$.
We shall construct a family $H$ of at most $\mathfrak c$ pairs $(x,U)$
such that the set of their first coordinates is dense in $X$.

*Constructing the family.* Start with $(x_0,\emptyset)$. For each sequence
$(x_n,U_n)$ of pairs already present, form
$$
S=X\setminus\left(\overline{\{x_n:n\in\mathbb N\}}\cup
                     \bigcup_{n\in\mathbb N}U_n\right).
$$
Do nothing if $S$ is empty. If $S\subseteq\overline{\{x\}}$ for some
$x\in X$, choose one such $x$ and add $(x,\emptyset)$. Otherwise, by
hypothesis, choose a sequence of open sets $V_j$ meeting $S$ with
$S\cap\bigcap_j V_j=\emptyset$. Choose $y_j\in S\cap V_j$ and add
each $(y_j,V_j)$.

Repeat this construction through all countable ordinals, taking unions
at limit stages. Every stage has at most $\mathfrak c$ pairs, since
$\mathfrak c^{\aleph_0}=\mathfrak c$ and each sequence gives only
countably many pairs. The final union $H$ has size at most $\mathfrak c$
because $\aleph_1\le\mathfrak c$. Every sequence from $H$ appears by
some countable stage, so $H$ contains the pairs specified for it.

*Density.* Write $D$ for the first projection of $H$. Suppose
$p\notin\overline D$. Let $Y$ consist of those $y$ for which some
open neighbourhood $U_y$ of $y$ misses $p$ and has $(y,U_y)\in H$.
Choose one such neighbourhood for each $y\in Y$. By the
[covering observation for countable spread](r1-countable-spread-implies-density-at-most-c.md)
there is a countable $C\subseteq Y$ with
$$
Y\subseteq\overline C\cup\bigcup_{y\in C}U_y.
$$

List the pairs $(y,U_y)$ for $y\in C$ together with $(x_0,\emptyset)$,
allowing repetitions. Their associated $S$ contains $p$ and misses $Y$.
The construction cannot have put $S$ inside a singleton closure, since
the chosen point would be in $D$ and $p$ would lie in $\overline D$.
Thus the construction gave pairs $(y_j,V_j)$ as above.
Some $V_j$ misses $p$, so $y_j\in Y$ although $y_j\in S$.
This contradiction proves density. $\blacksquare$
