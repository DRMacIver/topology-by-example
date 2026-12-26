---
name: Local path connectivity passes to gate spaces
kind: general
concerns:
  properties: [locally-path-connected, metrizable, second-countable]
status: lean
lean: TopologyByExample.GateSpace.locallyPathConnectedSpace
---
## Statement

Form the [gate space](../spaces/gate-space/index.md) $X(B,p)$ over
a nonempty second countable metrizable space $B$ with continuous
$p:B\to[0,\infty)^{\mathbb N}$. If $B$ is
[locally path connected](../properties/locally-path-connected.md),
then so is $X(B,p)$.

## Proof

The apex has a basis of radial sublevels, each contracting by
scaling the radius. Fix a centre $c$ of positive radius and an
open neighbourhood $U$ of $c$. Choose a radius $s$ strictly between
zero and $r(c)$ so close to $r(c)$ that the radial segment from $c$
down to $s$ lies in $U$.

For points $y$ sufficiently close to $c$, the radius is greater than
$s$. If the central height is positive, the height at $y$ is positive.
If the central height is below one, the height at $y$ is below one.
At an intermediate central height we can also arrange that every
positive label at $c$ stays positive and every label of value one
at $y$ has value one at $c$. Indeed, at most finitely many labels
can occur nearby since $ri\le1$ for an active label $i$, and each
label is continuous at intermediate heights.

Interpolate radius and height linearly from their values at $y$
to $s$ and the central height. Keep the base fixed. For an intermediate
central height, interpolate the labels linearly to the central labels
too. For an endpoint height keep the original labels. Whenever the
interpolated height is intermediate, the starting height was
intermediate, every active label was active at the start and a label
of value one persists. All radius bounds remain valid as the radius
decreases. These paths depend continuously on the starting point.
At the endpoint heights the encoded labels vanish, and at height one
the encoded base coordinates vanish as well.

For $y=c$ the path is the chosen short radial segment. Compactness
of the time interval keeps all the paths in $U$ for $y$ sufficiently
close to $c$. If the central height is one, they end at the same trunk
point. Otherwise their endpoints differ only in the base coordinate.
At radius $s$ the central data satisfy all the upper bounds strictly.
Since the active labels are finite in number, the same data are
allowed over a neighbourhood of the central base point, still giving
points of $U$. Local path connectivity of $B$ therefore joins the
endpoints to the central endpoint inside $U$ for all sufficiently
nearby $y$. $\blacksquare$
