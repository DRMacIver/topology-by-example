---
name: 'Generalized ordered spaces are monotonically normal'
kind: implication
hypotheses: [go-space]
conclusion: monotonically-normal
status: lean
lean: TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered
---
## Statement

Every [generalized ordered space](../properties/go-space.md) is
[monotonically normal](../properties/monotonically-normal.md).

## Proof

Fix a linear order $<$ whose convex open sets form a neighbourhood base at every point, and, independently of it,
a well-ordering $\prec$ of the underlying set. The space is $T_1$. For an open set $U$ and $x\in U$ let
$R(x,U)=\{z>x:[x,z]\subseteq U\}$ and $L(x,U)=\{z<x:[z,x]\subseteq U\}$. Each is an initial segment of the
corresponding ray from $x$, and both together contain a neighbourhood of $x$ minus $x$, since $U$ contains a convex
open neighbourhood of $x$. Let $r$ be the $\prec$-least element of $R(x,U)$ and $l$ the $\prec$-least element of
$L(x,U)$, whenever these sets are non-empty. Define $\mu(x,U)$ as the union of $\{x\}$, the interval $(x,r)$ (if
$R(x,U)\ne\varnothing$) and the interval $(l,x)$ (if $L(x,U)\ne\varnothing$). This is a convex subset of $U$
containing a neighbourhood of $x$. Open rays are open in a generalized ordered space, so $\mu(x,U)$ is open: a point
strictly between $x$ and $r$ lies in the open interval $(x,r)$, which is open, and similarly on the left; at $x$
itself the set contains a neighbourhood.

Let $x<y$, and suppose $\mu(x,U)\cap\mu(y,V)$ contains a point $z$ while $y\notin U$ and $x\notin V$. We derive a
contradiction, which proves that $\mu$ is a monotone normality operator.

* $z\ne x$: otherwise $x\in\mu(y,V)$, so $x=y$ or $x\in L(y,V)$, giving $[x,y]\subseteq V$ and $x\in V$.
* $z\ne y$: otherwise $y\in\mu(x,U)$, so $y\in R(x,U)$ and $y\in U$.
* $z>x$: if $z<x$ then $z\in\mu(y,V)$ with $z<y$ forces $z\in L(y,V)$, hence $[z,y]\subseteq V$ and $x\in V$.
* $z<y$: if $z>y$ then $z\in\mu(x,U)$ forces $z\in R(x,U)$ and $y\in U$.

So $x<z<y$, with $z\in(x,r)$ and $z\in(l,y)$, where $r$ is the $\prec$-least element of $R(x,U)$ and $l$ the
$\prec$-least element of $L(y,V)$. Since $[x,r]\subseteq U$ and $y\notin U$, we have $r<y$; likewise $l>x$. Thus
$x<l<z<r<y$. Now $[x,l]\subseteq[x,z]\subseteq U$ because $z\in R(x,U)$, so $l\in R(x,U)$ and, by minimality of
$r$, $r\prec l$ (the points differ). Symmetrically $[r,y]\subseteq[z,y]\subseteq V$, so $r\in L(y,V)$, and minimality
of $l$ gives $l\prec r$. This contradicts the asymmetry of $\prec$. $\blacksquare$
