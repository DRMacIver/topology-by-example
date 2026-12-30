---
name: Two points are the endpoints of an arc exactly when their projections to the square differ
status: lean
lean: TopologyByExample.BoundaryGerms.arc_iff
---
## Statement

Let $X$ be [the space](../index.md) and $\pi:X\to[0,1]^2$ its
projection to the square. Points $x,y\in X$ are the endpoints of an
[arc](../../../properties/arc-connected.md), a subspace homeomorphic
to $[0,1]$, if and only if $\pi(x)\ne\pi(y)$.

## Proof

The projection is a local homeomorphism, one-to-one off a
totally disconnected Cantor set. By the
[theorem on repeated projections](../../../theorems/totally-disconnected-multiple-fibres.md),
if an embedded arc contained two points of one fibre they
would be isolated in the arc, which is impossible.

Conversely write $\pi(x)=(a,b)$ and $\pi(y)=(c,d)$.
If $a=c$, the vertical segment joining these distinct points
has positive height at every interior parameter. If $a\ne c$,
use the path
$$
p(t)=\big((1-t)a+tc,\ \max((1-t)b+td,t(1-t))\big).
$$
Its first coordinate is strictly monotone and the second positive
for $0<t<1$. In either case the path is an embedding by compactness
of the interval and the Hausdorff property of the ordinary square.

[Lift the path](../../../theorems/compact-open-patch-duplication-lift-path.md)
with endpoints $x,y$. The lift is itself an embedding, since
composing it with the continuous projection gives an embedding.
$\blacksquare$
