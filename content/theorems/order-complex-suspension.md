---
name: Triangulating a suspension by two new maxima
kind: general
concerns: {properties: [cw-complex, compact, t2]}
status: lean
lean: TopologyByExample.McCord.Suspend.homeomorph
---
## Statement

Let $P$ be a finite order and $X$ a nonempty compact Hausdorff
space homeomorphic to $|P|$. Adjoin two incomparable vertices
above all the original vertices to obtain the order $S(P)$. Then
$|S(P)|$ is homeomorphic to the unreduced suspension of $X$.

## Proof

Identify $X$ with $|P|$. For $(x,t)\in X\times[0,1]$ give the new
vertices the weights
$$
s=\max(1-2t,0),\qquad n=\max(2t-1,0)
$$
and each original vertex $p$ the weight $(1-s-n)x(p)$. These
coordinates depend continuously on the point of the cylinder.
At most one new vertex has positive weight, so the support is a chain.

Given a point in the enlarged order complex, its two new weights $s,n$
determine $t=(1-s+n)/2$, since $s,n\ge0$, $s+n\le1$ and at most
one is positive. If $1-s-n>0$, division by this number recovers $x$.
Otherwise $t$ is an endpoint and any $x$ gives the point. Thus the map
is surjective and identifies exactly the points identified in the
suspension. It is a quotient map by compactness and Hausdorffness.
$\blacksquare$
