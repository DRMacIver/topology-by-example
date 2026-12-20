Delete countably many points from a space and suppose what remains
is totally disconnected. Call the deleted set $D$. If two points
of the original space are joined by an arc, every nontrivial stretch
of the arc has to meet $D$.

Take a sequence of these meetings running back towards the first
endpoint. It converges to that endpoint. Could it also converge to
the other one?

No. Both endpoints and the whole sequence lie on the arc, where
convergence is just convergence in a real interval. The sequence
might have other limits elsewhere in the space. To tell two points
apart, we only need an arc between those two.

### How many ways are there to approach a point?

Suppose every pair of distinct points is joined by an arc.
For each $x$, record all the sequences in $D$ converging to $x$.
The records distinguish every pair. There are at most $\mathfrak c$
sequences, so at most $2^{\mathfrak c}$ possible records.

We can use the same idea to build a very large example. Imagine a
binary tree in which the branches keep splitting as they approach
height one. A ray is described by an infinite word of zeros and ones.
A tip at height one can have many rays approaching it, and a ray
can approach many tips.

Give a tip a rule which reads the tail of a word and predicts its
first letter. A ray approaches that tip whenever the prediction is
right. Two different rules disagree on some tail. Prefixing that
tail by each of the two possible answers gives two rays, each
accepted by one tip and rejected by the other. The two rays together
contain an arc joining the tips.

There are $2^{\mathfrak c}$ rules. At each height below one only
finitely many letters have become visible, so deleting the rational
levels below one costs just countably many points. This is the idea
behind the large example. The paper gives a version which also
contains a copy of $\beta\mathbb N$.

### Where the answer changes

With unique sequential limits, one sequence in $D$ per point suffices
as soon as each point can be joined by a path to a different point.
A nondegenerate path-connected space with these properties has exactly
$\mathfrak c$ points.

The argument scales. Allow a dispersion set of size at most an infinite cardinal
$\lambda$. The largest arc-connected example then has
$2^{(\lambda^{\aleph_0})}$ points, while the largest path-connected
example with unique sequential limits has $\lambda^{\aleph_0}$.
In each construction a closed discrete set of tips has the maximum
size. To get an intermediate size $\kappa$ above the continuum, choose
$\kappa$ tips from that set and repeatedly add arcs between all pairs
of points so far. After countably many stages every pair has been
joined. The size stays $\kappa$, and the chosen tips remain closed
and discrete.

At the other extreme, replace arcs by injective paths and drop uniqueness
of limits. Keep the open interval and supply as many possible endpoints
as you wish. Allow any two of them to serve as the ends of the interval.
The ordinary rational points still form a dispersion set. Even if every
singleton must be closed, there is now **no upper bound** on the size
of the space.
