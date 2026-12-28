---
name: Isolating points by closed neighbourhoods in a small Lindelöf space
kind: general
concerns: {properties: [lindelof, t2, small-diagonal, cardinality-aleph-one, countable-closed-pseudocharacter]}
status: lean
lean: TopologyByExample.SmallDiagonal.countableClosedPseudocharacter
---
## Statement

A [Lindelöf](../properties/lindelof.md) [Hausdorff](../properties/t2.md)
space $X$ of cardinality at most $\aleph_1$ with a
[small diagonal](../properties/small-diagonal.md) has
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md).

## Proof

Fix $x\in X$. For each $y\ne x$, choose disjoint open neighbourhoods
$U_y$ of $x$ and $V_y$ of $y$. Give the points $y\ne x$ distinct indices
$i(y)<\omega_1$.

If no countable subfamily of the $\overline{U_y}$ isolates $x$, for
each $\alpha<\omega_1$ choose $z_\alpha\ne x$ belonging to all
$\overline{U_y}$ with $i(y)<\alpha$. Given an open neighbourhood $W$
of $x$, the closed set $X\setminus W$ is Lindelöf, so countably many
$V_y$ cover it. Their indices are bounded below $\omega_1$. Beyond
this bound $z_\alpha$ misses every one of those $V_y$ and hence lies
in $W$.

Thus the $z_\alpha$ have
[countable range](small-diagonal-cocountable-limits.md). Take $\alpha$
larger than the indices of all points in the range. Then
$z_\alpha\in\overline{U_{z_\alpha}}\cap V_{z_\alpha}$, a contradiction.
$\blacksquare$
