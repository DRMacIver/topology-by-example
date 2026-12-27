---
name: A closed tube lemma for quasi-H-closed factors
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.tube
---
## Statement

Let $Y$ be [quasi-H-closed](../properties/quasi-h-closed.md) and let $\mathcal U$
be an open cover of $X\times Y$. For each $x\in X$ there is an open neighbourhood $W$ of $x$
and a finite subfamily $\mathcal F\subseteq\mathcal U$ such that
$\overline W\times Y\subseteq\bigcup_{U\in\mathcal F}\overline U$.

## Proof

For each $y\in Y$ choose an open rectangle $A_y\times B_y$ about $(x,y)$
inside some $U_y\in\mathcal U$. Take a finite $F\subseteq Y$ with
$Y=\bigcup_{y\in F}\overline{B_y}$ and put $W=\bigcap_{y\in F}A_y$.
For each $y\in F$ one has
$\overline W\times\overline{B_y}\subseteq\overline{A_y\times B_y}\subseteq\overline{U_y}$.
Thus the $U_y$ for $y\in F$ suffice. $\blacksquare$
