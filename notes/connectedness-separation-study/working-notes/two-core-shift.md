# A two-core construction using a homeomorphism

This is an informal construction attempt. The concrete shift model
fails biconnectedness. The failure extends to a class of sparse
matchings and leaves a specific role for fixed points.

## How to get two dispersion sets

Use the [thin strip seed](../conjecture-5-countable-carriers.md#1-seed-data)
$Z$ with continuous projection to Baire space $V$. Its countable
closed discrete ports project bijectively to a countable dense set
$D$, and the fibres over $D$ are singletons. The seed is totally
disconnected. We use the informal
[countable-deletion crossing argument](archive/p2.md#3-countable-deletion-version-of-crossing)
as an input. To specify precisely the dependence on that argument,
the extra seed property needed below is this.

One can choose disjoint countable sets of nonports $Q_i$ for
$i\in\mathbb N$ such that after deleting any countable set of seed
points missing $Q_i$, continuous binary functions factor through
continuous binary functions on $V$ minus the deleted port coordinates.
Take disjoint dense batches of retained internal midpoints in every
internal row. Countably many batches work by scheduling the countable
row, basic window and batch requirements. The proof below applies
to any seed with these properties, independently of its construction.

Take a homeomorphism $h$ of $V$ with $D=D_0\sqcup D_1$ where
both sets are dense and invariant. In two copies of $Z$ identify
the left port at $d$ with the right port at
$$
m(d)=
\begin{cases}
d & d\in D_0,\\
h(d) & d\in D_1.
\end{cases}
$$
Call the resulting port sets $A,B$ respectively. As in the
[metric construction](archive/p2.md#4-two-densely-mixed-pieces-give-connected-finite-punctures-but-not-biconnectedness),
normalize the complete metrics to have diameter at most one and
distinct ports at distance one. This can be done by adjoining
continuous bump coordinates supported in locally finite disjoint
neighbourhoods of the ports and truncating at one. Use shortest
chains across the identifications. Each piece embeds isometrically
since a detour between distinct ports costs at least one. Distinct
nonidentified points have positive distance by closedness and
uniform separation of the ports. The two complete images are closed
and cover the quotient, so it is Polish. Both port sets are closed
discrete.

With $B$ deleted, the two projections agree at all remaining
identifications. With $A$ deleted, postcompose the right projection
by $h^{-1}$ instead. Each gives a continuous map to $V$ by closed
pasting. Each fibre is a singleton or the disjoint union of at most
two relatively closed totally disconnected pieces, by the singleton
port fibres. So both deletions leave totally disconnected spaces.

A continuous binary colouring on the full space factors on the two
copies, say by $u,v$. Density gives $u=v$ and $u=v\circ h$.
Conversely every invariant clopen of $V$ pulls back to a clopen.
Thus connectedness is equivalent to having no nontrivial invariant
clopen in $V$.

## A concrete choice

Use $V=\mathbb N^{\mathbb Z}$ with the bilateral shift. Take
$D_i$ to be sequences equal to $i$ outside a finite set for $i=0,1$,
omitting the constant sequence in each case. Both sets are dense,
countable and invariant, with only infinite orbits. These coordinates
can be arranged by a homeomorphism of the original reflection space.
Indeed any two countable dense subsets of Baire space are carried
to one another by a back-and-forth using the usual first-difference
ultrametric. A finite partial isometry can be extended to a fresh
point on either side by prescribing its distances to finitely many
old points. These conditions define a nonempty open set, since
one can follow the image of a closest point up to the required
split and choose a fresh digit. Complete the isometry by density.

The shift has no nontrivial invariant clopen since any two basic
cylinders meet after a sufficiently large translate. Its two
matching graphs together are far from dense in $V^2$. The following
obstruction proves both finite-deletion connectedness and failure
of biconnectedness.

## Where a discontinuity must live

Assume the quotient is connected. Protect a set of matched ports
whose left coordinates are dense in each matching type, meaning
each protected type is dense in $V$. Also protect one batch $Q_i$
in each copy. Delete any countable set missing these protected
points. Let $E\subseteq D$ be the left coordinates of deleted ports.
A continuous binary colouring has factors $u,v$ on $V\setminus E$
and $V\setminus m(E)$ respectively.

For each factor take the two closures in $V$ of its colour classes.
The ordered pairs of closed sets agree, because the two functions
agree on the same dense protected identity coordinates. In detail
each class is relatively open and its intersection with those
coordinates is dense in it. The same reasoning for the protected
shift coordinates shows that the ordered pair is invariant under
$h$. Thus the intersection $J$ of the two closed colour sets is
closed, invariant and contained in $E\cap m(E)$, by continuity on
the respective domains. If the colouring is nonconstant, $J$ must
be nonempty, since otherwise we have a nontrivial invariant clopen
partition of $V$. In particular **a whole orbit must be deleted**.

For the shift, take countably many disjoint protected port sets
each meeting every orbit in $D$ and dense in each matching type.
Each orbit is countably infinite. One way to keep both requirements
is to schedule all the orbit and basic open requirements together,
choosing a fresh point at every finite step. Together with separate
midpoint batches these give countably many disjoint countable sets
such that deleting any countable set missing any one of them leaves
the quotient connected. This implies finite-deletion connectedness.

Two of the sets already contradict biconnectedness. Extend them to
disjoint sets each meeting every uncountable closed subset of the
quotient by choosing two fresh points at each step in an enumeration
of those sets. There are at most continuum many steps and every
uncountable closed Polish set has size continuum. Both resulting
sets are dense since the space is connected and nontrivial. In
a separation of either one the ambient closures of the sides
would intersect in a closed set missing it, necessarily countable.
Deleting that intersection disconnects the whole space while missing
a protected set, impossible. Thus both extensions are connected.

## Restriction on a repair

For any connected example of this form with no fixed points in $D$,
two disjoint protected sets suffice. Give both colours to each
nontrivial orbit and keep both colours dense in each type. To do
this, schedule the density requirements first, colouring a fresh
point as desired and a distinct orbit mate oppositely if its orbit
is untouched. If the chosen point is in an already touched orbit,
both colours already occur there. Finish any untouched orbits.

More generally arrange both colours on all nontrivial orbits as
above while meeting the density requirements, including fixed
points if necessary. If the quotient is biconnected, at least one
of the two protected sets must fail. Hence some countable deletion
preserving a dense part of both graphs and a midpoint batch in
each copy yields a nonconstant colouring with nonempty closed
interface **entirely in the fixed ports**. In fact if there are
only finitely many fixed ports, deleting those alone allows the
same separation. The two closed colour sets give a continuous
invariant binary function on the complement of the fixed ports,
nonconstant there since both colours occur on open sets off the
interface. Pull it back to both pieces. This is incompatible with
finite removal in a candidate.

Thus the outstanding construction problem in this model is to
make countably many fixed ports essential collectively without
introducing a finite cut or two disjoint connected subspaces.
The shift example gives no such construction. The
[carrier construction](two-core-carrier-shift.md) identifies how
general the separator problem at fixed ports can be.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
