---
name: Repeating the vertices of an uncountable ccc complex gives a punctured space that is not Dieudonné complete
kind: general
concerns: {properties: [dieudonne-complete, cech-complete, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.tagged_not_dieudonne
---
## Statement

Given a [ccc complex](punctured-ccc-complex-extent.md) on an uncountable
set $E$, [repeat each vertex](ccc-complex-countable-copies.md) with tags in
$\mathbb N$, using the projection $E\times\mathbb N\to E$. The punctured
space of this new complex contains a sequence $(x_n)$ without a limit such
that, whenever $U_n$ is a neighbourhood of $x_n$ for each $n$, there is a
convergent sequence $(y_n)$ with $y_n\in U_n$ for all $n$. Consequently
this space is not [Dieudonné complete](../properties/dieudonne-complete.md).

## Proof

Choose a vertex $a$ with uncountably many neighbours $b$, meaning
that $\{a,b\}$ is a face. Such a vertex exists by
[avoidance](ccc-complex-avoidance.md) applied to empty forbidden lists
and a singleton outside the countable exceptional set.

Let $x_n$ have support $\{(a,n)\}$. Every point $p$ of the space has a
coordinate $(i,m)$ in its support. The neighbourhood of $p$ requiring this
coordinate to be present contains at most one $x_n$, so the sequence has
no limit. Choose basic
cylinders about these points inside the $U_n$. Only countably many
first coordinates occur among all their restrictions. Choose a
neighbour $b\ne a$ of $a$ outside that set. The point $y_n$ with support
$\{(a,n),(b,0)\}$ is in $U_n$, and the $y_n$ converge to the point
with support $\{(b,0)\}$. In a Dieudonné complete space such
[convergent selections](dieudonne-complete-convergent-selections.md) would
force $(x_n)$ to converge. $\blacksquare$

The space is an open subspace of a compact Hausdorff space, so it is
locally compact and hence
[Čech complete](weakly-locally-compact-t2-implies-cech-complete.md).
