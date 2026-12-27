---
name: Stokes' formula on a rectangular grid modulo two
kind: general
status: lean
lean: TopologyByExample.CubicalParity.stokes
---
## Statement

Work over the two-element field $\mathbb F_2$ on the lattice
$\mathbb N^{\mathbb N}$. A unit cube $(x,A)$ has lower vertex $x$ and
finite set of directions $A$. Its vertices are obtained by increasing
any subset of the coordinates in $A$ by one. Write $e_i$ for the
$i$th coordinate vector.

A *cochain* assigns a value $F(x,A)\in\mathbb F_2$ to each cube.
Its *coboundary* sums over the faces of codimension one,
$$
dF(x,A)=\sum_{i\in A}
  \bigl(F(x,A\setminus\{i\})+F(x+e_i,A\setminus\{i\})\bigr).
$$
Let $R$ be the rectangle $0\le x_i\le b_i$ for $i\in A$, with all
other coordinates fixed at zero and all $b_i$ nonnegative integers.
The integral $\int_R F$ is the sum of $F(x,A)$ over the unit cubes
in $R$ having direction set $A$. Then
$$
\int_R dF=\sum_{i\in A}\left(\int_{R\cap\{x_i=0\}}F+
                                  \int_{R\cap\{x_i=b_i\}}F\right),
$$
where each face uses directions $A\setminus\{i\}$.

## Proof

For each $i\in A$ fix all lower coordinates other than $x_i$ and sum
the two terms perpendicular to $e_i$ along this line of cubes. Every
interior face occurs twice and contributes zero. The remaining terms
are at $x_i=0$ and $x_i=b_i$. When $b_i=0$ these terms coincide and
cancel. Summing over the other lower coordinates and then over $i$
gives the formula. $\blacksquare$
