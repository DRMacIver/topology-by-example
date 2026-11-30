---
value: true
status: lean
lean: instance
---
Let $C \subseteq X$ be connected. We show that $C$ has at most one point.

The height $p \mapsto p_y$ is continuous on $X$, since every $U_\varepsilon(q)$ lies within
$\varepsilon$ of the height of $q$. So the set of heights of the points of $C$ is a connected
subset of $\mathbb{R}$. It is countable, as $X$ [is](countable.md), and a connected subset of
$\mathbb{R}$ with two points contains the uncountable interval between them; so all points of $C$
have the same height. Distinct points of $S \cup M$ have distinct heights, so either $C$ has at
most one point or $C \subseteq \{L, R\}$. The sets $\{p : p_x < \tfrac12\}$ and
$\{p : p_x > \tfrac12\}$ are open: they contain $U_1(L)$ and $U_1(R)$ respectively, and a small
square $U_\varepsilon(s)$ around each of their points $s \in S$; neither contains a point of $M$.
They are disjoint, cover $\{L, R\}$ and separate $L$ from $R$, so $C$ cannot contain both.
$\blacksquare$
