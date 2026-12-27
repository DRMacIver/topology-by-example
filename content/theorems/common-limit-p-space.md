---
name: Convergence to every point of a P-space
kind: general
concerns: {properties: [p-space, separable, hyperconnected]}
status: lean
lean: TopologyByExample.CommonLimit.exists_curve_iff_pSpace
---
## Statement

A nonempty [P-space](../properties/p-space.md) $X$ admits a
continuous curve $g:\mathbb R\to X$ converging to every point
of $X$ as its argument tends to $+\infty$ if and only if $X$
is [separable](../properties/separable.md) and
[hyperconnected](../properties/hyperconnected.md).

## Proof

*From the curve.* Every nonempty open set contains a tail of
the curve. Thus any two such sets intersect and the curve has
dense image. The image of the rationals is dense in that image
by continuity, so it is dense in $X$.

*From separability and hyperconnectedness.* Choose a countable
dense set $D$. For each $x$ and every $d\in D$ such that
$x\notin\overline{\{d\}}$, choose an open neighbourhood of $x$
missing $d$. The intersection $U_x$ of the chosen neighbourhoods
is open by the P-space property. Every member of $D\cap U_x$
is above $x$ in the specialisation preorder.

For $x,y\in X$, the open set $U_x\cap U_y$ is nonempty by
hyperconnectedness and so meets $D$. This gives a common upper
bound for $x,y$. Take a [curve converging to the closure of
$D$](directed-specialisation-countable-limits.md), which is all
of $X$. $\blacksquare$
