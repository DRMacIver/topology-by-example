---
name: Multiplication on a simply connected closed three-manifold
kind: general
concerns: {properties: [compact, t2, simply-connected, locally-n-euclidean, h-space]}
status: lean
lean: TopologyByExample.PL.hSpace_of_three
---
## Statement

Every [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md)
[simply connected](../properties/simply-connected.md) space $X$
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

*Puncture a top cell.* Take a
[finite triangulation](closed-three-manifold-triangulation.md).
A maximal simplex exists by nonemptiness, and its open interior
$V$ is three-dimensional by the
[link criterion and invariance of dimension](simplicial-three-manifold-links.md).
The complement $A$ of $V$ is a nonempty closed subcomplex.

Let $b$ be the centre of the cell and $U=X\setminus\{b\}$.
The overlap $U\cap V$ deformation retracts by radial projection onto an
interior two-sphere. In particular it is simply connected. The open set
$U$ is path connected too. Its path components are open, and a
component missing $V$ would be open and closed in $X$. Hence
every component meets $U\cap V$. By
[van Kampen](van-kampen-open-attachment.md), $U$ is simply
connected. Radially pushing the punctured cell to its boundary
gives a deformation retraction of $U$ onto $A$.

*Contracting the puncture.* [Simple connectivity gives $H_1(X;\mathbb Z)=0$](simply-connected-implies-trivial-first-homology.md).
Over every field $F$, the group
$H_3(X;F)$ is [nonzero](compact-manifold-trivial-first-homology-top-homology.md)
and [at most one-dimensional](manifold-top-line-injection.md).
In higher degrees [homology vanishes](manifold-homology-dimension.md).
Since [the Euler characteristic vanishes](closed-three-manifold-euler.md),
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

Since $X$ is compact Hausdorff, choose a continuous $\lambda\colon X\to[0,1]$ equal to one on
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
