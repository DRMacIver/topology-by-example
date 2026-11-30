---
value: true
status: lean
lean: instance
---
Let $C \subseteq X$ be connected. We show that $C$ has at most one point.

The height $p \mapsto p_y$ is continuous on $X$, since every $U_\varepsilon(q)$ lies within
$\varepsilon$ of the height of $q$. So the set of heights of the points of $C$ is a connected
subset of $\mathbb{R}$. It is countable, as $X$ [is](countable.md), and a connected subset of $\mathbb{R}$ with two
points contains the uncountable interval between them; so all points of $C$ have the same height
$h$.

*Height $0$.* Then $C \subseteq \{L, R\}$. The sets $\{p : p_x < \tfrac12\}$ and
$\{p : p_x > \tfrac12\}$ are open: they contain $U_1(L)$ and $U_1(R)$ respectively, and a small
square $U_\varepsilon(s)$ around each of their points $s \in S$; neither contains a point of $M$.
They are disjoint and cover $C$, and they separate $L$ from $R$, so $C$ cannot contain both.

*Height $h > 0$.* Points of $S$ have rational heights and points of $M$ irrational ones, and
distinct points of $M$ have distinct heights. So either $C$ is a single point of $M$, or
$C \subseteq S$. In the second case, the horizontal coordinate $p \mapsto p_x$ is continuous at
each point $s \in S$, since $U_\varepsilon(s)$ lies within $\varepsilon$ of $s_x$; so its values
on $C$ form a connected subset of $\mathbb{R}$, and they are rational, so they are a single
number. The points of $C$ then have the same coordinates, and $C$ has at most one point.
$\blacksquare$
