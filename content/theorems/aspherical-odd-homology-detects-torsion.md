---
name: Odd homology detects torsion in a finitely generated abelian fundamental group
kind: general
concerns:
  properties: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group, finitely-generated-homology]
status: lean
lean: TopologyByExample.AveragedCones.torsionFree_of_odd_vanishing
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md). If
$H_m(X;\mathbb Z)=0$ for some odd $m\ge 1$, then at any point $x$
where $\pi_1(X,x)$ is finitely generated and abelian, it is torsion-free.

## Proof

Fix such a point $x$. The homology of its path component
[embeds in that of $X$](homology-splitting-for-path-components.md),
and all based cubes and their homotopies stay in the component.
It therefore suffices to work in this path component. Write
$G=\pi_1(X,x)$ and suppose $G$ has nontrivial torsion. By the
structure theorem for finitely generated abelian groups there is a
nontrivial finite cyclic direct factor $C$ of $G$. Write
$r\colon G\to C$ for the projection.

*The cyclic complex.* Write $\mathbb Z[C]$ for the free abelian
group on $C$, with $C$ acting by translation. Choose a generator
$g$ of $C$. On any abelian group with a $C$-action by automorphisms,
let $D_j$ be $g-1$ for even $j$ and the norm $N=\sum_{t\in C}t$
for odd $j$. Consecutive operators compose to zero in either order.

On $\mathbb Z[C]$, every element killed by one operator is in the
image of the other. Indeed, vectors fixed by $g$ have constant
coefficients, and so are norms of multiples of a basis vector.
Vectors killed by $N$ have coefficient sum zero and are sums of
differences of basis vectors. Each difference telescopes along
powers of $g$, so is in the image of $g-1$. Let $M$ be the sum
of the two images. Every vector in $M$ has coefficient sum divisible
by $|C|$, so no basis vector belongs to $M$.

*Comparison with marked chains.* Take the
[chains on path-marked simplices](aspherical-torsion-free-abelian-homology.md)
$A_j$ of the component. Their bases carry free $G$-actions. The
complex is exact in positive degrees and the boundaries in degree
zero are precisely the chains of coefficient sum zero.

Construct homomorphisms $F_j\colon A_j\to\mathbb Z[C]$ satisfying
$$
 F_j(hz)=r(h)F_j(z),\qquad D_jF_{j+1}=F_j\partial .
$$
In degree zero send one representative of each orbit of basis
elements to a basis vector, extending by equivariance and linearity.
Then $F_0\partial$ takes values in the image of $D_0$, by the
coefficient sum condition. Given $F_j$, lift $F_j\partial$ through
$D_j$ on one representative of each orbit to define $F_{j+1}$.
For $j>0$ such lifts exist because
$D_{j-1}F_j\partial=F_{j-1}\partial^2=0$. Freeness of the action
allows equivariant extension, and translations commute with $D_j$.

*A nonzero class in every odd degree.* Start with a basis element
$z_0$ of $A_0$. Choose $z_{j+1}$ with
$\partial z_{j+1}=D_jz_j$, using the action of the subgroup $C$.
The first prescribed boundary has coefficient sum zero and all
subsequent ones are cycles. The vectors $F_{j+1}(z_{j+1})$ and
$F_j(z_j)$ have equal images under $D_j$, since $r$ fixes $C$.
Their difference lies in $M$. Hence every $F_j(z_j)$ lies outside
$M$, as $F_0(z_0)$ does.

For even $j$ the projection of $z_{j+1}$ to ordinary chains is a
cycle, since its boundary is a translation difference. If it bounded,
lifting a filling chain would express $z_{j+1}$ as a boundary plus
a sum of translation differences, since forgetting the marks
identifies just the $G$-orbits of generators. But $F_{j+1}$ sends
boundaries into the image of $D_{j+1}$ and translation differences
into the image of $g-1$. This would put $F_{j+1}(z_{j+1})$ in $M$.
Taking $j=m-1$ gives the contradiction. $\blacksquare$
