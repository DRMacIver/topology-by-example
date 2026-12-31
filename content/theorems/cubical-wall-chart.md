---
name: Flattening the boundary of a monotone union of octants
kind: general
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Apex.chart_plane
---
## Statement

Fix a centre $c\in\mathbb R^3$ and preferred signs
$d_i\in\{-1,1\}$ for $1\le i\le3$. Label each open octant about
$c$ by the set of $i$ for which $d_i(x_i-c_i)>0$ there. Select
a nonempty proper family $\mathcal A$ of the eight labels, closed
upwards under inclusion. The *wall* of this selection consists of
the points in the closure of both a selected and an unselected
octant.

Put $u=x-c$ and define
$$
H(u)=\max_{A\in\mathcal A}\min_{i\in A} d_i u_i,\qquad
\Phi(x)=u+\bigl(H(u)-d_1u_1\bigr)d .
$$
Then $x$ lies on the wall if and only if the first coordinate
of $\Phi(x)$ is zero.

## Proof

The empty label is unselected, so all the minima are over
nonempty sets. The labels of octants incident at $x$ are
exactly the sets lying between
$$
A_-=\{i:d_i u_i>0\}\quad\text{and}\quad
A_+=\{i:d_i u_i\ge0\}
$$
under inclusion. Some such octant is selected precisely when
$A_+$ is selected, or equivalently when $H(u)\ge0$. All are
selected precisely when $A_-$ is selected, or equivalently
when $H(u)>0$. Thus the wall is $H(u)=0$, and the first
coordinate of $\Phi(x)$ is $d_1H(u)$.

This is a homeomorphism of $\mathbb R^3$. Indeed
$H(u+td)=H(u)+t$, so $H(u)-d_1u_1$ is constant along $d$.
The inverse sends $y$ to $c+y-(H(y)-d_1y_1)d$. Both maps are
continuous and given by [finitely many affine formulas](finite-affine-shear.md)
since minima and maxima select their arguments. On the wall,
$\Phi$ agrees with linear projection along $d$ onto the plane
$u_1=0$ after subtracting $c$. $\blacksquare$
