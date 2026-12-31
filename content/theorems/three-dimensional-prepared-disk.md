---
name: Preparing a spanning disk with few returns in dimension three
kind: general
concerns: {properties: [compact, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.Patch.arrange
---
## Statement

Let $f$ be a homeomorphism of a [compact](../properties/compact.md)
metric space $X$. In the coordinates of an open embedding
$\mathbb R^3\to X$ put $C(s)=(s,0,0)$ for $0\le s\le 1$ and write
$p=C(0)$, $q=C(1)$. Let $O$ be an open neighbourhood of the arc,
with $f(O)\subseteq O$. Suppose the only fixed points of $f$ in
$O$ are $p$ and $q$, and in these coordinates
$$
 f(x)=2x\quad\text{near }p,\qquad
 f(x)=q+(x-q)/2\quad\text{near }q.
$$
Suppose an isotopy $G_t$ from the identity, stationary on a
neighbourhood of both ends, satisfies $G_t f C(s)\in O$ for
$0<s<1$ and
$$
 G_1 f C(s)=C(\sigma(s)),\qquad
 \sigma\colon [0,1]\to[0,1],\qquad \sigma(s)>s\quad(0<s<1).
$$

For each nonnegative integer $N$ there is an isotopy $J_t$
from the identity supported in $O$ such that $g=J_1f$ has
precisely the fixed points of $f$, agrees with $f$ near each
of them and has the following properties.

* For some $0<a<b<1$ there is a continuous $l\colon\mathbb R\to\mathbb R$
  positive on $(a,b)$ and zero elsewhere. Write $B(s)=(s,0,l(s))$.
  Then
  $$
  g C(s)=B(\tau(s)),\qquad
  \tau\colon[0,1]\to[0,1],\qquad \tau(s)>s\quad(0<s<1).
  $$
  Moreover $g C([a,1])\subseteq C((b,1])$.
* The disk $D=\{(s,0,z):a\le s\le b,\ 0\le z\le l(s)\}$ lies
  in $O$. Its boundary $S=C([a,b])\cup B([a,b])$ satisfies
  $g(S)\cap S=\varnothing$.
* No point of $D$ has period at most $N$ under $g$. An orbit
  visits $D$ at most three times during any $N+1$ successive
  iterates, including the starting point.

## Proof

First [raise the image arc](three-dimensional-side-tent.md),
then [accelerate along the source and separate the boundary](three-dimensional-free-loop.md),
taking $c=a$ in the acceleration. These changes give all
the conclusions except the bounds on visits and periods.

At each step the current map $k$ is replaced by $Q_1 k P_1$
where both isotopies have compact support in $O\setminus\{p,q\}$.
The change is postcomposition by the final map of
$Q_t k P_t k^{-1}$. This isotopy still has compact support in
$O\setminus\{p,q\}$, since $k(O)\subseteq O$ and $k$ fixes the
ends. Thus the next map again takes $O$ into itself, and the
correction is the identity near all fixed points.

Write $k$ for the resulting homeomorphism. Its first coordinate
on $C$ is continuous and fixes both endpoints, so $kC$ covers
$B([0,1])$. No return to $D$ from $D$ in positive time can land
on that image arc. Indeed the intersection of the arc with $D$
is $B([a,b])$. The first preimage of such a point belongs to
$C([0,a))$ by acceleration. Every further preimage stays there,
since $B=C$ on this part and the first coordinate advances
strictly in the interior. None of these preimages lies in $D$.

Choose an open neighbourhood $W$ of $D$ whose closure lies in
$O\setminus\{p,q\}$. Apply the [sparse return theorem](sparse-planar-returns.md)
to $k$ and $D$, with support in $W\setminus B([0,1])$. The new
map still has the prescribed values on $C$. Make the change
smaller than both the distance between $k(S)$ and $S$ and
the minimum displacement of $k^{-1}$ on $\overline W$. The
first bound keeps the boundary disjoint from its image. By the
second, the final correction cannot take $y\in W$ to
$k^{-1}(y)$, so no fixed point is introduced. Composing the
corrections gives the required isotopy.
$\blacksquare$
