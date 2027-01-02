---
name: 'At most one positive degree of homology for H-spaces under multiplicity-two refinements'
kind: general
concerns:
  properties: [path-connected, h-space, semilocally-contractible]
status: lean
lean: TopologyByExample.CWComplexes.Hopf.Split.one_degree
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md). Suppose that for any choice of open
neighbourhoods $W_x$ of the points $x\in X$ and any finite family of
singular simplices of the same dimension there are finitely many open
sets covering their images, each contained in some $W_x$, with no point
of $X$ in more than two of the sets.

Over any field $k$, at most one positive degree has nonzero singular
homology, and in that degree the dimension over $k$ is one.

## Proof

Write $H=\bigoplus_n H_n(X;k)$, let $1$ be the class of a point and
$\varepsilon$ the augmentation. For any linear functional $u$ killing
$1$, set $L_u=(u\otimes\mathrm{id})\Delta$, where $\Delta$ is the
diagonal. The [bound on the number of caps](h-space-finite-homology-bounded-refinements.md)
gives $L_vL_u=0$ whenever $v(1)=0$.
Applying $\varepsilon$ gives $v(L_u x)=0$ for every such $v$. Thus
$L_u x$ is a multiple of $1$, and applying $\varepsilon$ once more
shows that
$$
  L_u x=u(x)1.
$$

If positive homology occurs, choose a nonzero class $z$ of least
positive degree $m$. It is primitive since there are no two positive
degrees below $m$ contributing to its diagonal. Choose $u$ supported
in degree $m$ with $u(z)=1$. For any homogeneous $x$ of positive
degree, multiplicativity of the diagonal gives
$$
  L_u(zx)=x+(-1)^m z L_u x.
$$
Indeed, the term $z\otimes1$ of $\Delta z$ pairs only with terms
of $\Delta x$ of first degree zero, giving $x$ by the counit law.
The term $1\otimes z$ pairs with terms of first degree $m$, giving
the sign $(-1)^{m^2}$.

Now $L_u(zx)=0$ by degree and the displayed formula for a single
cap. If $u(x)=0$ we get $x=0$. Thus $u$ is injective on each
positive degree and zero off degree $m$, as required. $\blacksquare$
