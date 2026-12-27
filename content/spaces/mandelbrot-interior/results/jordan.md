---
name: 'Ambient coordinates for each component'
status: lean
lean: TopologyByExample.MandelbrotInterior.homeomorph_marked_component
order: 9
---
## Statement

Let $c\in U$ and let $V$ be its component in $U$. There is a homeomorphism
$e:\mathbb C\to\mathbb C$ with $e(0)=c$ taking the unit circle to $\partial V$,
the open unit disc to $V$ and the closed unit disc to $\overline V$.

## Proof

The [boundary of $M$](../../mandelbrot-boundary/locally-connected.md) is locally
connected. Adjoining the exterior to this boundary preserves local connectedness.
Indeed small exterior discs around points near the boundary can be joined to nearest
boundary points by short segments. Torhorst's theorem applied on the sphere now
gives local connectedness of the frontier of each complementary domain $V$.

Fill all bounded complementary domains of $\overline V$, obtaining $K$. This
compact connected set lies in $M$, since the exterior of $M$ is connected and
unbounded. Its complement is connected. The closure of $V$ is locally connected
by the same short-segment argument, and filling preserves local connectedness.
The frontier of $K$ lies in $\overline V$. Removing any one frontier point leaves
a connected set, since the remainder of the frontier lies in the closure of the
connected set $V$ and all other interior points can be joined to that remainder
along straight segments. An interior point cannot disconnect $K$ either, since
a small punctured disc about it is connected and has the point in its closure.

By the Jordan boundary criterion for full locally connected plane continua without
cut points, $\partial K$ is a Jordan curve. The bounded side is the interior of $K$,
which is connected, contains $V$ and lies in $U$. Thus it is $V$, and $K=\overline V$.
The Schoenflies theorem gives the homeomorphism. A disc automorphism, extended
radially outside the disc using its boundary values, adjusts the marked point. $\blacksquare$
