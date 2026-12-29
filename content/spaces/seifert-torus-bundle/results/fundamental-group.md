---
name: The fundamental group
order: 2
status: lean
lean: TopologyByExample.SeifertTorus.fundamental_group
---
## Statement

At every point of $X$ the fundamental group is isomorphic to
$D=L\rtimes_\rho\Gamma$. This *semidirect product* has underlying
set $L\times\Gamma$ and multiplication
$$
(\ell,g)(m,h)=(\ell+\rho(g)m,gh).
$$

## Proof

The multiplication is composition of the transformations in the
[definition of $X$](../index.md). These transformations act freely
since the action on $U$ is free and a translation fixing a point
is the identity.

Take an open sheet in $U$ and an open ball of radius $1/2$ in $V$,
using the maximum norm. The product is disjoint from its translates
by nonidentity elements of $D$. A translate meeting it must preserve
the sheet, forcing $g=1$, and two points in the ball differ in every
coordinate by less than one. The quotient map is open, so these
products exhibit $q$ as a covering.

Both factors of $U\times V$ are simply connected and path connected.
Choose a lift of the basepoint. Each based loop lifts to a path from
that lift to a unique translate. Homotopy lifting makes the translating
element independent of the representative of a loop class.
Concatenating loops multiplies the translating elements, with the
order determined by the convention for concatenation. Inverting
the elements if necessary gives a homomorphism to $D$. It is onto
by path connectedness of the covering space. Its kernel is trivial,
since every loop lifting to a loop contracts upstairs and its
contraction projects to $X$. $\blacksquare$
