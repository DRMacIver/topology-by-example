---
name: Moving an image arc onto a graph above its source
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.prepare
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$. Use an open embedding $\mathbb R^3\to X$ as
coordinates and put $\alpha(s)=(s,0,0)$, $0\le s\le1$. Suppose
$O$ is an open neighbourhood of this arc in which the only fixed
points of $f$ are $p=\alpha(0)$ and $q=\alpha(1)$. In coordinates
suppose $f(x)=2x$ near $p$ and $f(x)=q+(x-q)/2$ near $q$.

Let $G_t$ be an isotopy from the identity, stationary on an open
neighbourhood of $p$ and $q$. Suppose $G_t f\alpha(s)\in O$ for
all $0<s<1$ and $t\in[0,1]$, and
$$
 G_1 f\alpha(s)=\alpha(\tau(s)),\qquad
 \tau\colon[0,1]\to[0,1],\qquad s<\tau(s)\quad(0<s<1).
$$

There are isotopies $P_t,Q_t$ from the identity supported in
compact subsets of $U=O\setminus\{p,q\}$, with $P_1$ fixing
$\alpha([0,1])$ pointwise, such that
$$
 \operatorname{Fix}(Q_1 f P_1)=\operatorname{Fix}(f),\qquad
 Q_1 f P_1\alpha(s)=(h(s),0,l(h(s)))
$$
for some $h\colon[0,1]\to[0,1]$ with $h(s)>s$ on $(0,1)$.
The continuous function $l\colon\mathbb R\to\mathbb R$ is
positive on an interval $(a,b)$ with $0<a<b<1$ and zero
elsewhere. The full strip
$$
 \{(s,0,z):0\le s\le1,\ 0\le z\le l(s)\}
$$
lies in $O$. The maps of each isotopy and their inverses are
jointly continuous in time and position.

## Proof

Take $0<a<v<1$ so that $f\alpha(s)$ lies in the stationary
neighbourhood whenever $s\notin(a,v)$. The image of $[a,v]$
under $G_1 f\alpha$ is compact and misses $q$ by injectivity.
Since $\tau(s)>s$ there, we may take $v<b<1$ with
$\tau([a,v])\subseteq(a,b)$.

*Raising the destination.* Each transverse section
$$
 D_s=\{(s,w,z): |w|,|z|\le r\},\qquad a\le s\le b,
$$
lies in $U$ and satisfies $f(D_s)\cap D_s=\varnothing$ for a
single sufficiently small $r>0$. This follows by compactness of
$[a,b]$ from the open conditions $(s,w,z)\in U$ and
$f(s,w,z)\ne(s,w',z')$ at $w=z=w'=z'=0$.

Put $l(s)=\max(0,\min(r/2,s-a,b-s))$. Apply the
[vertical motion formula](manifold-single-crossing.md) with
heights $0,l(s)$ and constant margin $r/2$. It gives an isotopy
supported in the union of the sections whose final map $R$
takes $\alpha(s)$ to $(s,0,l(s))$ and preserves every $D_s$.
Consequently $g=Rf$ has exactly the fixed points of $f$.
A new fixed point would require $x$ and $f(x)$ in a common
section.

*Moving the middle.* Put $H_t=RG_tR^{-1}$ and
$B=g\alpha([0,a]\cup[v,1])$. The isotopy $H_t$ is stationary
on a neighbourhood of $B$. For $a<s<v$ the point
$H_t g\alpha(s)$ stays in $U\setminus B$. Indeed, $R$ preserves
$U$, the original tracks avoid $p,q$ by injectivity, and
$H_t$ fixes $B$ pointwise. For $a\le s\le v$ the final point
$H_1g\alpha(s)$ has strictly positive height $l(\tau(s))$ and
therefore misses the entire source arc.

Use the [motion allowing initial contacts](three-dimensional-initial-contacts.md)
in $U\setminus B$ for $g$, with source $\alpha([0,1])$ and
active subarc $g\alpha([a,v])$. An affine reparametrisation
makes this a coordinate interval in the chart carried by $g$.
The resulting precomposition fixes the source pointwise. The
postcomposition fixes $B$, which is already in its required
position. Combining this postcomposition with $R$ gives the
result with $h=\tau$. $\blacksquare$
