## Can we bypass every point on the list?

Take one point off a circle and identify the remainder with the real
line. Remove the rational points as well. Only the irrationals remain,
and no connected subset of the irrationals contains two distinct points.
Yet any two surviving points can be joined on the original circle by
a path missing any one of the deleted points we specify.

A countable set meeting every connected subset with more than one point
is called a *countable dispersion set*. For two distinct points outside such
a set, what could force a single entry of the list to block every path
between them?

One answer comes from fixed points. In a locally connected completely
metrizable space where every continuous self-map has a fixed point,
there is always such an entry. Consequently, if the space has a countable
dispersion set, it cannot contain a circle.

## A self-map built from a detour

Suppose we can join $a$ to $b$ within an open neighbourhood, but every
such path has to go through $z$. Suppose also that a detour leaving the
neighbourhood lets us avoid $z$. Choose arcs inside the neighbourhood
from $z$ to $a$ and from $z$ to $b$. We can take the first arc straight
to $a$, or take the second to $b$ and return to $a$ by the detour.

Here is how to turn the two routes into a self-map. Think of a
continuous function with values in $[0,1]$ as a clock. Set it to one
at $z$ and to zero on the detour and outside the neighbourhood.
On the side of the cut containing $a$, send each point to the place
on the second route given by its clock reading. Everywhere else use
the first route. The two rules agree wherever we have to switch
between them, since both routes start and finish at the same points.

Each route initially takes us away from the side on which we use it.
On the route towards $b$, the only way back to the side of $a$ is
by the detour. There the clock sends us to $z$. Even $z$ moves, to $a$.
We have constructed a continuous map with no fixed point.

In a space with the fixed-point property this contradiction shows that
any possible bypass can be made inside every open set where the
endpoints were joined. If each listed point can be bypassed separately,
we can now avoid them one at a time, keeping each later path within a small
neighbourhood of the preceding one. Completeness lets us extract
a compact connected set containing the two endpoints and missing
every point on the list. For a dispersion set that is impossible.

## How high is a branch?

The Polish spaces study of *Topology by Example* asked whether a locally
connected Polish space with the fixed-point property and dimension at
most one could fail to be contractible (TBE-OP-5473). The solution
excluded circles and contracted the space along its unique arcs. The
argument above brings spaces with countable dispersion into the same
picture. In fact absence of a circle, dimension at most one and
countable dispersion are equivalent for locally connected Polish spaces
with the fixed-point property. The same three tests work if we start
with contractibility.

To see how dimension enters, fix a root and give each point a height
that increases along arcs from the root. For contraction, it is enough
to move each point towards the root at a steady rate in height. For
dimension, we need to control how much height a branch gains when it
leaves a neighbourhood of an entire rooted arc.

The paper builds that control into the height function. The components
of narrow bands of heights then give a neighbourhood base. Split the
space into points of rational height and points of irrational height.
In either part, a band with endpoints of the other kind has both open
and closed trace. The trace of each component of the original band is
clopen too. This gives two
zero-dimensional pieces, enough to bound the dimension by one.

We used local connectedness to know that the components of open
bands are open. Does a contractible Polish space with countable dispersion still
have dimension at most one? We prove it for a countable closed cover
by compact or connected locally connected pieces. We also show that
in every closed subset of such a contractible space, even without the
cover, the relation of being joined by a path is closed.
It follows that on a dense $G_\delta$ set of points there are arbitrarily
small closed path connected neighbourhoods in the whole space.
