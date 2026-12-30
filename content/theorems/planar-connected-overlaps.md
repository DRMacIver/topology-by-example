---
name: 'Preserving intersections of small connected neighbourhoods in the plane'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_connected_neighbourhoods
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous. Suppose that for each $R>0$ one can
choose a connected open neighbourhood $V_x$ of each $x\in K$ in
the plane, contained in $B(x,R)$, such that
$$
 V_x\cap V_y\ne\varnothing\quad\Longrightarrow\quad
 V_{f(x)}\cap V_{f(y)}\ne\varnothing.
$$
Then $f$ has a fixed point.

## Proof

Suppose $f$ has no fixed point, and take $a,R$ from the
[displacement estimate](planar-displacement-scale.md). Apply the
[cover obstruction](planar-cover-detours.md) to $U=\bigcup_{x\in K}V_x$.
It gives an overlapping pair $V_x,V_y$ whose images cannot be joined
in $U\cap B(f(x),a/2)$.

Yet $V_{f(x)}$ and $V_{f(y)}$ intersect. Their union is connected
and contained in $U\cap B(f(x),a/2)$, since the centres are within
$2R$ of one another and $3R<a/2$. This connected open subset of the
plane contains a path between the images, a contradiction.
$\blacksquare$
