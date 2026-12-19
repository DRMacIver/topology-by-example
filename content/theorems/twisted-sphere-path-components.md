---
name: 'Points and circles as the path components over a sphere'
kind: general
status: lean
lean: TopologyByExample.TwistedDisk.sphere_alternatives
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, connected, path-connected]
  spaces: [sphere, circle]
---
## Statement

Consider the existence of a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space
$X$ which is [connected](../properties/connected.md) and admits a
continuous surjection onto the [two-sphere](../spaces/sphere/index.md)
whose fibres are precisely the path components, each a singleton or
homeomorphic to the [circle](../spaces/circle/index.md), with both
kinds present. The [continuum hypothesis](../axioms/ch.md) implies
this existence assertion and the [Open Coloring Axiom](../axioms/oca.md)
implies its negation.

## Proof

Let $D$ be the closed unit disk in $\mathbb C$. Under the continuum
hypothesis give the nonconstant paths in the plane meeting the interior
of $D$ distinct ranks below $\omega_1$. Independently rank the closed subsets of the plane
the same way. There are at most continuum many of either, since a
path is determined by its values at rational times and the plane has a
countable base.

For each path $g$ choose in rank order a fresh centre $p$ in its
image and in the open disk. Distances from an interior image point
run through an interval of positive length even within the disk's
interior, and only countably many centres have been used.
Write $E$ for the centres.

At $p$ choose a rotation $u_p:(0,\infty)\to S^1$ varying
continuously with the radius. For $q\ne p$ put
$$
d_p(q)=u_p(|q-p|)\frac{q-p}{|q-p|}.
$$
We require every direction as a cluster value at $p$ along each
closed set ranked at most as high as $g$ and accumulating at $p$
after removal of $p$. We also require this along the images under
$g$ of the time windows $|s-t|<1/n$, $n\geq1$, where $t$ is a
boundary point of the nonempty proper closed set $g^{-1}\{p\}$.
These images also accumulate at $p$ after removal of $p$.

For each of these countably many sets request visits to every
basic open arc infinitely often. Choose a witness for each request
at a strictly smaller positive radius than before, tending to zero.
Prescribe the required rotation at each chosen radius and interpolate
by paths on the intervening closed intervals, extending constantly
above the first radius. For any fixed closed set, only countably
many centres belonging to it can have missed its test, namely
earlier centres and isolated points of the set.

In $D\times(S^1)^E$ take the closed set of $(q,z)$ satisfying
$z_p=d_p(q)$ whenever $q\ne p$. Violations are open by continuity
off the centre. The projection to $D$ has circles over $E$ and
singletons elsewhere. It is closed with connected fibres, so
inverse images of connected subsets are connected. A separation
of such an inverse image would project to a separation of the subset.

Off $E$, lifts of small relative balls form a connected neighbourhood
base. Over $p\in E$ only $z_p$ needs extra control, as finitely
many other coordinates vary continuously near $p$. Use
$|q-p|<r,\ z_p\in A$ for small $r$ and an open arc $A$. The part
off $p$ is the full lift of the connected image of $(0,r)\times A$
by $(s,a)\mapsto p+s\,u_p(s)^{-1}a$. Every point over $p$ in this
neighbourhood lies in its closure, by fixing $a$ and letting $s$
decrease to zero. This proves local connectedness.

For closed $H$ upstairs its projection $F$ is closed. At every centre
in $F$ passing its test, lift points of $F$ approaching the centre
with directions converging to any chosen value. All other coordinates
converge by continuity. Thus $H$ contains the entire fibre there.
It is therefore saturated under the projection retaining the disk
and only the countably many exceptional coordinates. Its image
is compact in a metrizable space, hence a $G_\delta$. Pulling back
gives perfect normality since compact Hausdorff spaces are normal.

No path upstairs projects to any ranked $g$. At the assigned
boundary time the coordinate $z_p$ would have every direction as
a cluster value, contrary to continuity. Collapse the inverse image
of the boundary of $D$ to a point. The quotient is compact Hausdorff
and connected. It is locally connected because the collapse is
a quotient map, and perfectly normal since images of countable
unions of closed sets are countable unions of closed sets. The base
becomes the one-point compactification of the open disk, a sphere.
Its added point has singleton fibre and the interior circles survive.

Along a path the projection is locally constant wherever it avoids
the added point, by lifting a short closed subinterval to the
uncollapsed space. The inverse image in time of any one finite
value is thus both open and closed. The projection is constant.
Since points and circles are path connected, the fibres are
precisely the path components.

Under open colouring, [a map with these fibres constant on paths is constant](oca-point-circle-fibres.md),
so it cannot be onto the sphere. $\blacksquare$
