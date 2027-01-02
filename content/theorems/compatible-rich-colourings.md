---
name: 'Rich colourings compatible with an equivalence relation'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ContactRigid.fused_color
---
## Statement

Let a countable group $G$ act transitively on a countable set $X$ and
preserve an equivalence relation $R$ on $X$. Let $D\subseteq X$ be an infinite
set containing only finitely many points of each class, and suppose that for
each $g\ne1$ there are only finitely many $x\in D$ with $gx\mathrel R x$.
Let $z\in X$, and suppose that for all finite $A\subseteq G$ and
$E,S\subseteq X$ there is $g\in G$ such that

* $g^{-1}z$ is not related to any point of $S$,
* for $a\in A$ and $x\in E$ the point $agx$ is not related to $g^{-1}z$ or
  to any point of $S$, and
* for $a,b\in A$ and $x,y\in E$, if $agx=bgy$ then $ax=by$, and if
  $agx\mathrel R bgy$ then $ax\mathrel R by$.

Then there is a colouring $c=(t,m):X\to\{0,1,2\}^2$, with $c(z)=(2,0)$, that
is [rich](rich-colourings.md) on $D$ and has the following properties.

* For all $x\ne y$ there is $g\in G$ with $t(gx)=0$ and $t(gy)\ne0$, and
  with $t(gy)=1$ if $x$ and $y$ are not related.
* If $x\mathrel R y$ and neither $t(x)$ nor $t(y)$ is $2$, then
  $t(x)=t(y)$.
* For all finite $A\subseteq G$ and $E,S\subseteq X$ there is $g\in G$ with
  $c(g^{-1}z)=(2,2)$, and with $agx\notin S$ and $c(agx)=(t(ax),0)$ for all
  $a\in A$ and $x\in E$.

## Proof

Call a colouring of a subset of $X$ *compatible* if it has the second
property on that subset. We show that each of the following requests can be met
by a compatible colouring of finitely many points, none of them related to any
point of a given finite set $d\subseteq X$.

*Patterns.* Given finite $J\subseteq G$, $S\subseteq X$ and
$f:J\to\{0,1,2\}^2$, ask for $x\in D\setminus S$ with $c(gx)=f(g)$ for
$g\in J$. For $g\in J$ and $y\in d$, the points $x\in D$ with
$gx\mathrel R y$ lie in the class of $g^{-1}y$, so there are finitely many.
For distinct $g,h\in J$ there are finitely many $x\in D$ with
$gx\mathrel R hx$, since then $h^{-1}gx\mathrel R x$. Any other
$x\in D\setminus S$ has pairwise unrelated translates $gx$, $g\in J$, none
of them related to a point of $d$.

*Telling points apart.* Given $x\ne y$, ask for $g$ with $t(gx)=0$ and
$t(gy)\ne0$, and with $t(gy)=1$ if $x$ and $y$ are not related. We first find
$g$ such that neither $gx$ nor $gy$ is related to a point of $d$. For
every finite set some point of $D$ is not related to any of its members. Take
$w$ not related to any point of $d$, and $b_u\in G$ with $b_uu=w$ for
$u\in X$. Take $v$ not related to any point of
$d\cup\bigcup_{u\in d}b_u^{-1}d$, and $g$ with $gy=v$. If $gx$ is not
related to any point of $d$, this $g$ will do. Otherwise
$gx\mathrel R u$ with $u\in d$. Then $b_ugx\mathrel R w$, so $b_ugx$ is not
related to a point of $d$, and neither is $b_ugy=b_uv$. So $b_ug$ will do.
Colour $gx$ by $(0,0)$. Colour $gy$ by $(2,0)$ if $x\mathrel R y$, and by
$(1,0)$ otherwise. In the second case $gx$ and $gy$ are not related, so this
is compatible.

*Arrays.* Let $A\subseteq G$ and $E,S\subseteq X$ be finite, and let
$f:A\times E\to\{0,1,2\}$ satisfy $f(a,x)=f(b,y)$ if $ax=by$, and also if
$ax\mathrel R by$ and neither value is $2$. Ask for $g$ with
$c(g^{-1}z)=(2,2)$, and with $agx\notin S$ and $c(agx)=(f(a,x),0)$ for
$a\in A$ and $x\in E$. Take $g$ as in the assumption for $A$, $E$ and
$S\cup d$. The conditions on $g$ show that the required colours are
consistent and compatible, and that none of the points coloured is related to
a point of $d$.

*Combining the requests.* There are countably many requests. List them and
meet them one after another, each time on points not related to $z$ or to any
point coloured earlier. Give colour $(2,0)$ to all other points, among them
$z$. Related points both with $t\ne2$ were coloured at the same stage, so $c$
is compatible. It satisfies all the requests. Since $c$ is compatible, the
function $f(a,x)=t(ax)$ is allowed for the arrays, and this gives the third
property. $\blacksquare$
