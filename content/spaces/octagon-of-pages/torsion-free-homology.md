---
value: true
status: lean
lean: TopologyByExample.CWOctagon.Octagon.torsionFreeHomology
---
Use integral [singular homology](../../glossary/singular-homology.md).
We show that the relations contributed by the four cylinders leave a
torsion-free quotient in every degree.

*The pieces.* In the [boundary calculation](results/boundary-isomorphism.md)
the three circuits have just the relation with all coefficients one.
Thus Mayer–Vietoris gives $H_2(F)=\mathbb Z$. In $K_b$ the three
nonzero degrees on the distinct core circles give an injection on
$H_1$ of the attaching circles, so $H_2(K_b)=0$. The higher groups
of both spaces vanish, since the graphs and circles have no homology
above degree one.

Write $V=H_1(F)$ and $P_b=(a_b)_*$ on $V$.
For $D$ and $B$ use the open covers of the
[first homology calculation](trivial-first-homology.md). The first
homology groups vanish. In degree two, $H_2(F)$ at the centre is
covered by the overlap and the outer spines have no second homology.
Hence the second homology injects into one copy of $V$ per page.
It is free, and for $D$ it vanishes. Indeed, a pair $(v_0,v_1)$ in
the image satisfies $v_0+v_1=0$ and $P_b v_b=0$, forcing both
entries to vanish by the boundary isomorphism.

In degree three the connecting map identifies homology with the
zero-sum tuples of integers on the pages. All higher groups vanish.
Choose the generator $(1,-1)$ for $D$. By
[naturality of the connecting map](../../theorems/mayer-vietoris-boundary-naturality.md)
its image $w_j$ in $H_3(B)$ under $s_j$ is the difference of the
two chosen page coordinates, with the type-zero one first.
In label order $00,01,10,11$ these differences are
$$
w_0=e_{00}-e_{10},\quad w_1=e_{01}-e_{11},\quad
w_2=e_{00}-e_{11},\quad w_3=e_{01}-e_{10}.
$$
Here $e_j$ denotes a standard coordinate vector. The first three
form a basis of the zero-sum tuples and $w_3=w_0+w_1-w_2$.

*The relations.* Put $A=F\times B$ and $Q_{bc}=(a_b\circ\tau^c)_*$
on $V$. Write $N_j=\ker Q_j$. Apply Mayer–Vietoris to $X$, deleting
the central product in one open set and the four final ends in
the other. The overlap retracts onto four copies of $F\times D$.
The [Künneth basis](../../theorems/integral-kunneth-basis.md)
shows that all groups of the pieces and overlaps are free.
By [naturality of cross products](../../theorems/integral-cross-product.md)
the map from each overlap to its final end is surjective in all
degrees. Indeed it acts on the first factor by the boundary map
with the indicated change of parameter and on the second by the
identity.

We can therefore eliminate the four final ends from the cokernel
of the overlap map. This leaves $H_n(A)$ modulo the sum of the
images of the four kernels. On classes crossed with a point of $D$,
the kernels are zero in degree zero, $N_j$ in degree one and $H_2(F)$
in degree two. They repeat three degrees higher by crossing with
the generator of $H_3(D)$. In degrees zero and three there are
no relations. In degree one they span $V$ as above. In degree two
they give the whole summand $H_2(F)\otimes H_0(B)$. In degree five
they give $H_2(F)\otimes H_3(B)$ since the $w_j$ span. There are
no relations in higher degrees.

*Degree four.* The relations lie in the direct summand
$V\otimes H_3(B)$. In the basis $w_0,w_1,w_2$ their subgroup is
$$
\{(u_0+t,u_1+t,u_2-t):
u_0\in N_{00},\ u_1\in N_{01},\ u_2\in N_{10},\ t\in N_{11}\}.
$$
Suppose a positive integer $m$ times $(v_0,v_1,v_2)$ lies in this
subgroup. Choose $s\in V$ uniquely by
$$
P_0s=P_0v_0,\qquad P_1s=-P_1v_2,
$$
using the boundary isomorphism. Applying $P_0$ to the first
coordinate and $P_1$ to the third shows that $t=ms$.
Thus $m(v_0-s),m(v_1-s),m(v_2+s),ms$ lie in the four respective
kernels. Their target groups are free, so the same holds without
the factor $m$. The tuple itself lies in the relation subgroup.

This proves that the cokernel is torsion-free in all degrees.
By exactness any torsion class in $H_n(X)$ has zero image in
the free homology of the overlap, so belongs to this cokernel
and vanishes. $\blacksquare$
