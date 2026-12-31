---
name: A meridian test for removing fixed points in a ball
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Cone.remove_of_meridian
---
## Statement

Let $B$ be the closed unit ball in a finite-dimensional real normed
space $V$. Let $e\colon V\to X$ be an open embedding into a metric
space and $f\colon X\to X$ continuous. Suppose $a\in\partial B$
satisfies
$$
 e(a)\notin f(e(B)), \qquad f(e(-a))\notin e(B).
$$
Suppose also that whenever $x,y\in\partial B$ and $f(e(x))=e(y)$,
the segment $[x,a]$ misses the half-open segment $(0,y]$.
On a round ball this excludes $y$ from the meridian arc running
from $x$ down to $a$.

There is an isotopy $J_t$ of $X$ from the identity, stationary
outside $e(\operatorname{int} B)$, with
$$
 \operatorname{Fix}(J_1 f)=\operatorname{Fix}(f)\setminus e(B).
$$

## Proof

Apply the [radial comparison](fixed-point-cone-comparison.md) with
$$
 \Phi(z)=z+\max(0,1-\|z\|)a.
$$
Replacing $a$ by $ca$ for $0<c<1$ gives the identity plus a
contraction of Lipschitz constant at most $c$. The contraction
mapping theorem gives a unique inverse image of every point.
The reverse triangle inequality bounds the distance between the
outputs below by $1-c$ times the distance between the inputs. Thus the inverses are continuous. These
homeomorphisms fix the exterior and boundary of $B$ and converge
uniformly on $B$ to $\Phi$ as $c$ tends to one.

Suppose $f(e(x))=e(y)$ with $x,y\in B$ and
$\Phi(tx)=sy$ for $tx\in L(x)$ and $sy\in L(y)$, where
$0\le s,t\le1$. If $t=0$, then $sy=a$, forcing $y=a$.
Hence $t>0$ and $\|x\|=1$. Now
$$
 tx+(1-t)a=sy.
$$
If $s=0$, taking norms in $tx=-(1-t)a$ gives $t=1/2$ and $x=-a$.
The two exclusions therefore give $s>0$ as well. Thus $\|y\|=1$
and the displayed equation violates the segment condition.
$\blacksquare$
