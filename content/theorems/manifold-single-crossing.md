---
name: Moving an image arc through a single contact in dimension three
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Crossing.Setup.pass
---
## Statement

Let $f$ be a homeomorphism of a locally compact metric space
$X$, and let $O$ be an open subset containing no fixed point of
$f$. Use an open embedding $e\colon\mathbb R^3\to X$ to write
$(s,w,z)$ for the point $e(s,w,z)$.

For $a\le b$ let $l\le r$ be continuous functions on $[a,b]$ agreeing at
the endpoints. Suppose the closed strip
$$
S=\{(s,0,z):a\le s\le b,\ l(s)\le z\le r(s)\}
$$
lies in $O$. For compact sets $C,B\subseteq X$ suppose
$$
 f(C)=\{(s,0,l(s)):a\le s\le b\}\cup B,
$$
where $B$ misses every nondegenerate vertical segment of $S$,
including its ends. Suppose also that
$$
 S\cap C\subseteq\{(t,0,h)\},\qquad
 a\le t\le b,\quad l(t)<h<r(t),\quad f(t,0,h)\ne(t,0,l(t)).
$$

There are isotopies $P_u,Q_u$ from the identity, each supported
in a compact subset of $O$, such that $P_1$ fixes $C$ pointwise,
$Q_1$ fixes $B$ pointwise and
$$
 Q_1(s,0,l(s))=(s,0,r(s)),\qquad
 \operatorname{Fix}(Q_1 f P_1)=\operatorname{Fix}(f).
$$
In particular the final composite agrees with $f$ near each
fixed point.

## Proof

*Vertical motions.* Consider any two continuous heights $L\le R$
between $l$ and $r$. We can move the graph of $L$ to that of
$R$ pointwise along vertical lines by an isotopy supported
in a compact subset of $O$, keeping every point outside a given
open set $V$ stationary, provided $V$ contains the nondegenerate
vertical segments between these graphs. In particular we may
exclude $B$ from $V$.

Work in coordinates, intersecting $V$ with an open
neighbourhood of $S$ with compact closure inside the preimage
of $O$. Extend $L,R$
constantly beyond the two endpoints. The triples $(s,w,u)$ for
which
$$
 (s,w,z+u)\in V \quad\text{for every } L(s)\le z\le R(s)
$$
form an open set. Indeed one may parametrise the segment by
a fixed compact interval. Let $d(s)$ be the distance from
$(s,0,0)$ to the complement of this set in the maximum norm,
taking $d=1$ if the complement is empty. Thus $d$ is continuous
and positive wherever $L<R$.

Write $A=R-L$, suppressing $s$. Where $A>0$ replace $z$ by
$$
\max\left\{z,\min\left\{
 z+A-\frac A d|w|,\,
 z+\frac A d(z-L+d),\,
 R+\frac{d}{A+d}(z-L)
\right\}\right\}.
$$
Elsewhere leave $z$ unchanged. Each line map is strictly
increasing. The displacement is between $0$ and $A$, so the
formula is continuous even where $d$ vanishes. A moving point
has $|w|<d$ and $L-d<z<R+d$, hence lies in $V$. At $w=0$ the
formula takes $L$ to $R$. Interpolate linearly with the identity.
The maps and their inverses vary continuously by compactness of
the support times the time interval. Extend by the identity
outside the chart.

*Passing the contact.* If $S$ misses $C$, take the vertical motion
from $l$ to $r$ with $V=O\setminus(B\cup C)$ and conjugate $f$
by its endpoint. The motion fixes $C$ and $B$ pointwise, and
conjugation preserves the fixed set since it lies outside $O$.

In the remaining case consider the segment
$$
 D=\{(t,0,z):l(t)\le z\le h\}.
$$
The intersection $f(D)\cap D$ misses $f(C)$. Indeed a point in
all three sets must come from $D\cap C$, hence be $f(t,0,h)$.
But the only point of $f(C)$ on $D$ is $(t,0,l(t))$.

Choose a neighbourhood of $f(D)\cap D$ with compact closure
inside $O\setminus f(C)$. Both $f(D)$ and $D$ are segments in
three-dimensional charts. By
[disjunction of chart lines](three-dimensional-chart-lines.md),
an arbitrarily small isotopy supported in this neighbourhood
has endpoint $J$ with $Jf(D)\cap D=\varnothing$. Take its
displacement smaller than the minimum of $d(y,f^{-1}(y))$
on the closure when nonempty. Then $g=Jf$ agrees with $f$ on
$C$ and has exactly the same fixed points.

By compactness choose an open neighbourhood $U$ of $D$ in $O$
with $g(U)\cap U=\varnothing$. Choose a continuous intermediate
height $l\le m\le r$ with $m(t)>h$ such that all nondegenerate
segments between $l$ and $m$ lie in $U$. Indeed first choose a
constant convex combination of $l,r$ whose height at $t$ is just
above $h$ and whose whole segment from $l(t)$ lies in $U$. The
same containment holds for nearby parameters by compactness.
Interpolate with $l$ using a continuous cutoff equal to one at $t$
and supported in this parameter neighbourhood.

Move $l$ to $m$ with $V=U\setminus B$, and call the endpoint
$H$. Then $Hg$ has the same fixed points as $g$, since a new
one would require both $x$ and $g(x)$ to lie in $U$. The strip
from $m$ to $r$ misses $C$. Thus as in the first case we can
conjugate $Hg$ by the endpoint $K$ of the remaining vertical
motion fixing $B\cup C$ pointwise. Taking $P_1=K^{-1}$ and
$Q_1=KHJ$ gives the stated isotopies by inversion and composition.
$\blacksquare$
