---
name: 'Subspaces of $\Sigma$-products of first countable spaces are $W$-spaces'
kind: general
concerns: {properties: [first-countable, w-space]}
status: lean
lean: TopologyByExample.SigmaGroup.wSpace
---
## Statement

Every space that embeds in a $\Sigma$-product of
[first countable](../properties/first-countable.md) spaces is a
[$W$-space](../properties/w-space.md).

## Proof

Identify the space with its image in $\prod_{i\in I}Y_i$ and let
$p$ be the target of the neighbourhood game. At each $p_i$ choose
a decreasing countable neighbourhood base $(V_{in})_{n\in\mathbb N}$.
Each reply $x$ differs from $p$ at only countably many coordinates,
since both differ from a fixed tuple at only countably many
coordinates. List these coordinates for each reply, using finite
or empty lists as needed.

In round $n$ require membership in $V_{in}$ at all coordinates $i$
among the first $n$ entries of each earlier list. These finitely many
conditions give a neighbourhood of $p$. At coordinate $i$, either
every reply agrees with $p_i$ or some reply puts $i$ on its list.
In the second case the test $V_{in}$ is imposed at every sufficiently
late round $n$. Thus the replies converge coordinatewise to $p$,
which is convergence in the subspace topology. $\blacksquare$
