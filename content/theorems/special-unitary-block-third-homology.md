---
name: The standard two-dimensional special unitary block detects third homology
kind: general
status: lean
lean: TopologyByExample.SpecialTwo.Split.standard_injective
concerns:
  properties: [admits-topological-group-structure]
---
## Statement

Let $E$ be a finite-dimensional complex inner product space. Write
$\mathrm{GL}(E)$ for its group of invertible linear maps with the
matrix topology and $\mathrm{SU}(2)$ for the group of unitary $2\times2$
matrices of determinant one. Given complex linear maps
$i:\mathbb C^2\to E$ and $p:E\to\mathbb C^2$ with $pi=1$, the map
$$
\mathrm{SU}(2)\longrightarrow\mathrm{GL}(E),\qquad
U\longmapsto 1+i(U-1)p
$$
induces an injection on third integral homology.

## Proof

This map acts by $U$ on the chosen copy of $\mathbb C^2$ and fixes
$\ker p$ pointwise. A choice of basis in the complement identifies it
with the standard block inclusion. We show that the first inclusion
into $\mathrm{GL}_2(\mathbb C)$ and each subsequent enlargement of the
block induce injections.

*The first column.* An element of $\mathrm{SU}(2)$ is uniquely of the form
$$
\begin{pmatrix}z&-\overline w\\ w&\overline z\end{pmatrix},
\qquad |z|^2+|w|^2=1.
$$
Thus $\mathrm{SU}(2)$ is homeomorphic to $S^3$. Normalise the first column
of an invertible matrix and complete it by this formula. This gives a
continuous retraction of $\mathrm{GL}_2(\mathbb C)$ onto $\mathrm{SU}(2)$.

*Adding a dimension.* For $r\ge3$ let $\mathrm{GL}_r(\mathbb C)$ act on
the unit sphere by $g\cdot x=gx/\|gx\|$. Fix a unit vector $u$.
With respect to $\mathbb C u\oplus u^\perp$, its stabiliser consists of
the matrices
$$
\begin{pmatrix}a&b\\0&D\end{pmatrix},
\qquad a>0,\quad D\in\mathrm{GL}(u^\perp).
$$
This group is path connected. Indeed each complex general linear group
is path connected, since $1+z(g-1)$ joins $1$ to $g$ as $z$ follows a path
from zero to one avoiding the finitely many zeros of its determinant.
Projection to $D$ retracts the stabiliser onto the copy of
$\mathrm{GL}(u^\perp)$ with $a=1$ and $b=0$.

For $x\ne u$ put $v=u-x$ and
$$
s(x)=1-\frac{vv^*}{v^*u}.
$$
The denominator has real part $\|v\|^2/2>0$. The identity
$v^*u+u^*v=\|v\|^2$ gives $s(x)^*s(x)=1$, and $s(x)u=x$.
This supplies one continuous section, with $-s(-x)$ supplying the other.
The equator in the real sphere $S^{2r-1}$ has dimension $2r-2>3$.
Thus [stabiliser inclusion](sphere-action-stabiliser-low-homology.md)
induces an isomorphism on $H_3$. Composing it with the split inclusion
of $\mathrm{GL}(u^\perp)$ gives the required injection at each step.
$\blacksquare$
