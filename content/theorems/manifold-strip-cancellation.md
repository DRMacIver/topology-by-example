---
name: Cancelling fixed points along a strip by an ambient isotopy
kind: general
concerns: {properties: [compact, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.ChartStrip.cancel_strip
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space and
$f$ a homeomorphism of $X$. Let
$e\colon E=\mathbb R\times\mathbb R\times\mathbb R^n\to X$ be an
open embedding, where $n\ge2$. In the coordinates $(s,z,w)$ put
$$
B=\{(s,0,0):0\le s\le1\},\qquad
T=\{(s,z,0):0\le s\le1,\ 0\le z\le c(s)\},
$$
where $c\colon\mathbb R\to\mathbb R$ is continuous and nonnegative
on $[0,1]$. Suppose
$$
f(e(s,0,0))=e(s,c(s),0)\quad(0\le s\le1),\qquad
\operatorname{Fix}(f)\cap e(T)\subseteq e(B).
$$

Assume also that on some open neighbourhood $U$ of $B$ in $E$,
$$
(s,z,w)\in U,\quad f(e(s,z,w))=e(s,u,w)
\quad\Longrightarrow\quad
z=0,\quad w=0,\quad (s\notin[0,1]\ \Longrightarrow\ u<0).
$$

There is an isotopy $F_t$ of $X$ from the identity fixing the
complement of the chart pointwise, with
$$
\operatorname{Fix}(F_1\circ f)=\operatorname{Fix}(f)\setminus e(B).
$$
Moreover $F_1$ equals the identity near each remaining fixed point.
Each $F_t$ is a homeomorphism and both $F_t(y)$ and $F_t^{-1}(y)$
are continuous in $(t,y)$.

In particular, if $c(0)=c(1)=0$ and $c$ is positive on $(0,1)$,
the motion removes exactly the two fixed points at the ends of $B$.

## Proof

*Separating the first coordinates.* Choose a compact neighbourhood
$N$ of $B$ inside $U$. Set $A=T\setminus\operatorname{int}N$ and
write $s(x)$ for the first coordinate of $x$. Consider
$$
R=\{(x,y)\in A\times T:s(x)=s(y)\}.
$$
On the compact part of $R$ where $x\in N$, the distance
$d(f(e(x)),e(y))$ is strictly positive. Indeed, equality of the
two images would force $x\in B$ by the hypothesis on $U$, since
both transverse coordinates are zero. Choose $\delta>0$ strictly
below these distances. Project the compact set
$$
\{(x,y)\in R:d(f(e(x)),e(y))\le\delta\}
$$
onto its first factor to obtain a compact set $K\subseteq A$
disjoint from $N$.

The compact intersection $f(e(K))\cap e(T)$ misses $f(e(N))$ by
injectivity. It also misses all fixed points, since a fixed point
in $f(e(K))$ would already belong to $e(K)$. Take an open
neighbourhood $O$ of the intersection with closure in the chart
and disjoint even in its closure from both protected sets.

Extend the first coordinate on $e(K)$ to a continuous real
function on $X$ by Tietze's theorem. By
[separation of first coordinates at planar intersections](manifold-plane-separation.md)
there is an isotopy $H_t$ from the identity fixing the complement
of $O$ such that, for $g=H_1\circ f$,
$$
x\in K,\quad y\in T,\quad g(e(x))=e(y)
\quad\Longrightarrow\quad s(x)\ne s(y).
$$
Take the displacement less than $\delta$ and also less than a
positive lower bound for $d(f(q),q)$ on $\overline O$. This
prevents new fixed points in $O$. Outside $O$ the fixed points
are unchanged since $H_1$ fixes each point there and is injective.
Thus $g$ has the original fixed points, with $H_1$ equal to the
identity near them. Moreover $g=f$ on $e(N)$.

Now if $x,y\in T$ satisfy $s(x)=s(y)$ and $g(e(x))=e(y)$ then
$x\in\operatorname{int}N$. Otherwise $(x,y)\in R$ and the
displacement bound gives $x\in K$, contradicting separation.

*Thickening the strip.* The subset of $E\times E$ given by
$$
s(x)=s(y),\qquad g(e(x))=e(y),\qquad x\notin\operatorname{int}N
$$
is closed and misses $T\times T$. By compactness and the tube
lemma there is a compact neighbourhood $D$ of $T$ such that
$D\times D$ still misses this set.

Consequently the hypothesis on $U$ applies to any pair in
$D\times D$ with equal first and transverse coordinates and
$g(e(x))=e(y)$, since $x\in N$ and $g(e(x))=f(e(x))$.
In particular the only fixed points of $g$ in $e(D)$ lie on
$e(B)$. Indeed equality with $x=y$ forces $z=w=0$ and excludes
$s$ outside $[0,1]$ by the strict negative height there.

*Vertical motion.* Apply the
[downward isotopy](vertical-isotopy-below-strip.md) in
$\operatorname{int}D$, sending the entire top below zero, and
extend it through $e$ by the identity to an isotopy $G_t$.
The compact support inside the chart gives joint continuity
of the extensions and their inverses.

If $G_1g$ fixes $e(x)\in e(D)$ then $g(e(x))=e(y)$ for some
$y\in D$, since $G_1$ preserves $e(D)$. The first and transverse
coordinates agree. Thus $x=(s,0,0)$. For $s\in[0,1]$ the image
under $g$ is on the top and $G_1$ moves it strictly below zero.
For other $s$ the image is already below zero and cannot move up.
Both cases contradict the fixed point condition.

Outside $e(D)$ the fixed points remain unchanged, with $G_1$ equal
to the identity on a neighbourhood of each. Thus $F_t=G_tH_t$ gives
the result. The fixed points of $f$ on $e(B)$ correspond precisely
to the zeros of $c$ in $[0,1]$, giving the assertion about the two
ends. $\blacksquare$
