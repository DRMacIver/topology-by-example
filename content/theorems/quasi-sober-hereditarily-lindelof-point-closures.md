---
name: Small covers by parts of point closures
kind: general
concerns:
  properties: [quasi-sober, hereditarily-lindelof, density-at-most-c]
status: lean
lean: TopologyByExample.GenericCovers.cover
---
## Statement

Let $X$ be [quasi-sober](../properties/quasi-sober.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
Choose an open neighbourhood $U_x$ of each point $x$. There is a set
$A\subseteq X$ of size at most $\mathfrak c$ such that
$$
X=\bigcup_{x\in A}\bigl(U_x\cap\overline{\{x\}}\bigr).
$$

## Proof

For each nonempty closed set $F$ choose a point $p(F)$ and two proper
closed subsets $L(F),R(F)$ of $F$ such that
$$
F\subseteq L(F)\cup R(F)\cup
\bigl(U_{p(F)}\cap\overline{\{p(F)\}}\bigr).
$$
If $F$ is the union of two proper closed subsets, use those and any
point of $F$. Otherwise quasi-sobriety gives a generic point $p(F)$ of
$F$. Take $L(F)=R(F)=F\setminus U_{p(F)}$.

Build a family $\mathcal C$ of closed sets starting from $X$, closing
under $L,R$ on nonempty members and under countable intersections.
This takes at most $\mathfrak c$ sets. Indeed, iterate these operations
through the countable ordinals, taking unions of the families at limit
stages. Each stage still has size at most $\mathfrak c$ since
$\mathfrak c^{\aleph_0}=\mathfrak c$. The union of all stages also
has size at most $\mathfrak c$, and each countable subfamily already
occurs at some countable stage.

Fix $y\in X$. The intersection $F$ of all members of $\mathcal C$
containing $y$ belongs to $\mathcal C$. Indeed, their complements
cover $X\setminus F$, so countably many suffice by hereditary
Lindelöfness. Neither $L(F)$ nor $R(F)$ can contain $y$, by minimality
of $F$. Thus $y\in U_{p(F)}\cap\overline{\{p(F)\}}$. The points
$p(F)$ for nonempty $F\in\mathcal C$ give the required set.
$\blacksquare$
