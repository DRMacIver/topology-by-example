---
name: Endpoints of arcs in ray spaces
kind: general
concerns: {operators: [ray-resolution], properties: [arc-connected]}
status: lean
lean: TopologyByExample.RayResolution.exists_arc_iff
---
## Statement

Distinct points $x,y$ of a [ray space](../operators/ray-resolution.md)
are the endpoints of an [arc](../properties/arc-connected.md)
if and only if their labels $p,q$ have a common lower bound in
the order on labels.

## Proof

*From an arc to a lower bound.* Let $\gamma:[0,1]\to R(X)$
be an embedding from $x$ to $y$. The set $D_p$ of points
with label at most $p$ is closed. Its complement contains every
higher ray of each of its points and the whole central ray.
The same holds for $D_q$.

Suppose the arc leaves $D_p\cup D_q$. The parameters where
it does so form a nonempty open subset of $(0,1)$, hence an
uncountable set. The arc [uses only countably many
labels](ray-space-label-support.md), so some label $r$ occurs
twice outside $D_p\cup D_q$. The
[height on this ray extended by zero](ray-space-height-coordinate.md)
is continuous on the arc. Composed with $\gamma$, it is zero
at the endpoints and positive at some interior parameter.
It takes an intermediate positive value on each side of that
parameter. Both occurrences give the same image point, contrary
to injectivity.

Thus the arc is covered by $D_p$ and $D_q$. Both are met, so
connectedness gives a point on the arc in their intersection.
Its label is a common lower bound.

*From a lower bound to an arc.* For a common lower bound $r$
take $d$ greater than both endpoint heights. The basic set
$B(r,(0,\infty),d)$ contains both points and is
[arc connected](ray-space-local-bases.md). $\blacksquare$
