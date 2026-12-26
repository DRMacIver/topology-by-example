---
name: Singular homology with arbitrary commutative ring coefficients
status: lean
lean: TopologyByExample.SpokedCircle.singularHomology
order: 8
---
## Statement

For every commutative ring $R$, the
[singular homology](../../../glossary/singular-homology.md) of $X$
satisfies

$$
H_0(X;R)\cong R,\qquad H_1(X;R)\cong R,\qquad
H_n(X;R)=0\quad(n\ge 2).
$$

## Proof

By the [isomorphism induced by $j$](homology-maps.md) it suffices to
compute the homology of $A$. Cover $A$ by two open arcs, each obtained
by deleting a different point. Both are contractible and their
intersection is the disjoint union of two contractible arcs.
The Mayer–Vietoris sequence for this open cover gives vanishing in
degrees $n\ge 2$, since both covering sets and their intersection
have zero homology in positive degrees. Its remaining part is

$$
0\longrightarrow H_1(A;R)\longrightarrow R^2
\xrightarrow{\ d\ } R^2\longrightarrow H_0(A;R)\longrightarrow 0.
$$

The two components of the intersection each map into the single
component of either covering arc. With opposite signs for the two
inclusions, $d(a,b)=(a+b,-a-b)$. Its kernel is
$\{(r,-r):r\in R\}$, a copy of $R$. Its cokernel is also $R$, by the
sum of coordinates. Exactness gives both asserted isomorphisms.
$\blacksquare$
