Suppose a continuous map takes a compact connected space onto the
sphere. Pick a point over the north pole and another over the south
pole. Could the space be locally connected, yet offer no path between
these two points?

Under the continuum hypothesis we can make it much harder to travel
than that. **Every path stays over a single point of the sphere.**
There are still paths to take. Over some points we have a whole
circle to walk around. Over the others we have just one point.
Those are exactly the path components, and the space is locally
connected, Hausdorff and perfectly normal.

Gary Gruenhage had already shown under the continuum hypothesis
that even a locally connected perfectly normal continuum can fail
to be arcwise connected. Here the extra information about what
the path components look like makes it possible to ask a precise
question in the other direction. The open colouring axiom rules
out this arrangement of points and circles.

## How to stop a path

Begin with a closed disk. At one interior point $p$, replace the
point by a circle of directions. On the rest of the disk a point
$q$ has a prescribed direction
$$
                 u_p(|q-p|)\frac{q-p}{|q-p|},
$$
where $u_p$ is a continuous rotation depending on the distance.
Think of this as a coordinate which has to vary continuously along
a path. Exactly at $p$ the coordinate is free.

Given a proposed nonconstant trip through $p$, choose the rotation so that
in every short time window around a suitable visit, the coordinate
off $p$ comes arbitrarily close to every direction. What value
could we give it at the visit itself? Even allowing a pause at
$p$ does not help. Use a boundary point of the set of times
spent there, taking the boundary within the time interval.

Under the continuum hypothesis we can assign a different centre
to every proposed nonconstant trip meeting the interior. Each
rotation can also be asked to pass countably many other tests.
These govern how closed sets approach the circle, and they are
what gives perfect normality. Collapsing the boundary turns the
disk into a sphere.

## Why a circle matters

On a circle, mark the points with rational first coordinate.
There are only countably many marks, since a vertical line hits
the circle at most twice. Yet every connected subset containing
two distinct points meets a mark. Its first coordinates form an
interval of positive length.

The open colouring argument works whenever each fibre has some
countable set meeting every nondegenerate compact connected
subset of that fibre. The sets can be chosen independently, with
no continuity requirement as the base point varies. The target
can be any metrizable space.

Under the same hypotheses on the total space, the conclusion is
local path connectedness. The hard part is getting from connected
sets to paths. First we find connected subspaces with countable
bases crossing between prescribed open sets. Then we make a
metrizable projection which keeps enough of these crossings intact
to build a path downstairs and lift it back up. Since our space
is connected, paths can now join any two points, including our
two travellers over opposite poles.

The paper also treats a weaker condition on each fibre. Ask that
every family of pairwise disjoint compact connected sets with more
than one point be countable. This is the Suslinian condition.
It suffices under open colouring if the individual compact connected
sets in the fibre have countable bases. Adding Martin's axiom at
$\aleph_1$ gives those bases automatically.

Mary Ellen Rudin asked whether it is consistent that every locally
connected perfectly normal compact Hausdorff space is metrizable.
Her question, recorded by Gruenhage in *Open Problems in Topology*
(1990), Question 2.3 (TBE-OP-0399), remains open. Our positive
theorem uses a map with a condition on the fibres and concludes
local path connectedness.
