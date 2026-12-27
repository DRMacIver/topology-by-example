---
name: 'Polarized partitions of $\omega$-covers'
kind: general
concerns:
  properties: [t1, omega-lindelof, omega-menger, menger]
status: lean
lean: TopologyByExample.PolarizedCovers.criterion
references:
- source: tsaban-2003-selection-milestone
  locator: 'Problem 14.2, p. 19 of arXiv:math/0312182'
---
## Statement

Say that $X$ has the **polarized partition relation** for
[$\omega$-covers](../properties/omega-menger.md) if the following holds.
Given two $\omega$-covers $\mathcal U,\mathcal V$ and a finite coloring of
$\mathcal U\times\mathcal V$, there are $\omega$-subcovers
$\mathcal A\subseteq\mathcal U$ and $\mathcal B\subseteq\mathcal V$
such that at most two colors occur on $\mathcal A\times\mathcal B$.

Say that $X$ **splits finite blocks** if for every sequence of finite
families $\mathcal M_n$ with union an $\omega$-cover, there is a set
$I\subseteq\mathbb N$ such that both
$$
\bigcup_{n\in I}\mathcal M_n
\quad\text{and}\quad
\bigcup_{n\notin I}\mathcal M_n
$$
are $\omega$-covers. The blocks may overlap.

For a [$T_1$](../properties/t1.md)
[$\omega$-Lindelöf](../properties/omega-lindelof.md) space, the polarized
partition relation holds exactly when the space is
[$\omega$-Menger](../properties/omega-menger.md) and splits finite blocks.
Equivalently, one may replace the $\omega$-Menger property here by the
[Menger property in every finite power](omega-selection-powers.md).

## Proof

*Finite selections and splitting give polarized partitions.*
[Two iterated limits of the coloring](polarized-omega-windows.md) give
two colors. Finite selections give blocks of rows and columns such that
the colors are controlled between different blocks. Splitting assigns
disjoint sets of blocks to the two sides.

*Polarized partitions give both conditions.*
A [three-color comparison of the indices](polarized-omega-blocks.md)
gives splitting. Using countable subcovers and the $T_1$ axiom,
[marking the innings by omitted points](polarized-omega-menger.md)
gives the $\omega$-Menger property. $\blacksquare$
