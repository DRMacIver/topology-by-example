---
name: Multiplication on a simply connected homogeneous complex with homeomorphism fixed points
kind: implication
hypotheses: [cw-complex, compact, homogeneous, euler-characteristic-zero, homeomorphism-fixed-point-property, simply-connected]
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[homogeneous](../properties/homogeneous.md) [simply connected](../properties/simply-connected.md)
[CW-complex](../properties/cw-complex.md) with
[Euler characteristic zero](../properties/euler-characteristic-zero.md).
If every [homeomorphism of $X$ has a fixed point](../properties/homeomorphism-fixed-point-property.md),
then $X$ admits an [H-space structure](../properties/h-space.md).

## Proof

*The top cell.* Take a cell of greatest dimension $d$, possible by
compactness. Its interior $V$ is open in $X$, with complement a
closed subcomplex $A$. By [homogeneity](cw-compact-homogeneous-implies-manifold.md)
every point has a chart in $\mathbb R^d$. The
[degree-one Hurewicz isomorphism](degree-one-hurewicz.md)
gives $H_1(X;\mathbb Z)=0$. Thus
[$d=3$](cw-manifold-fixed-point-dimension.md).

Let $b$ be the centre of the cell and $U=X\setminus\{b\}$.
The overlap $U\cap V$ deformation retracts by radial projection onto an
interior two-sphere. In particular it is simply connected. The open set
$U$ is path connected too. Its path components are open, and a
component missing $V$ would be open and closed in $X$. Hence
every component meets $U\cap V$. By
[van Kampen](van-kampen-open-attachment.md), $U$ is simply
connected. Radially pushing the punctured cell to its boundary
gives a deformation retraction of $U$ onto $A$.

*Contracting the puncture.* Over every field $F$, the group
$H_3(X;F)$ is [nonzero](compact-manifold-trivial-first-homology-top-homology.md)
and [at most one-dimensional](manifold-top-line-injection.md).
In higher degrees [homology vanishes](manifold-homology-dimension.md).
It follows that
$$
0=\chi(X)=1-0+\dim_{\mathbb Q}H_2(X;\mathbb Q)-1.
$$
In positive degrees the inclusion of $A$ [induces injections](manifold-cell-homology-injective.md)
on homology over each $F$, so $H_2(A;\mathbb Q)=0$ and
$H_j(A;F)=0$ for $j>3$. Also $H_3(A;F)=0$ by
[puncturing](manifold-punctured-top.md).
The [field test](homology-vanishing-field-test.md) gives
$H_j(A;\mathbb Z)=0$ for every $j\ge2$. Since $A$ is simply
connected, this makes it acyclic. Thus $A$ is
[aspherical](acyclic-simply-connected-implies-aspherical.md)
and hence [contractible](cw-simply-connected-aspherical-implies-contractible.md).
So $U$ is contractible as well.

*Multiplication.* Collapse $A$ to a point. The quotient is the
one-point compactification of $V\cong\mathbb R^3$, so the quotient
map may be written $q\colon X\to S^3$, with $S^3$ the group of
unit quaternions.

Choose a continuous $\lambda\colon X\to[0,1]$ equal to one on
$A$ and zero on a neighbourhood of $b$. For a contraction $C$
of $U$ starting at the identity, set
$$
K_t(x)=C_{t\lambda(x)}(x)\quad(x\ne b),\qquad K_t(b)=b.
$$
This is continuous since it agrees with the identity near $b$.
As $K_1$ is constant on $A$, it factors through $q$ as $gq$ for
a continuous $g\colon S^3\to X$. Put
$$
\mu(x,y)=g\big(q(x)q(b)^{-1}q(y)\big).
$$
Both translations by $b$ are $K_1$. Hence they fix $b$ and
are homotopic to the identity relative to $b$, as required.
$\blacksquare$
