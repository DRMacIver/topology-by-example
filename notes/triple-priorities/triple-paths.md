# Path and local homotopy leads for the ranked triples

These are informal arguments. The ranks are those of the original 1,000
triples. The local definitions use open bases for local simple connectedness,
local contractibility, local arc connectedness and local injective path
connectedness. Arcs are embeddings. A single simply connected neighbourhood
at each point suffices for the weak local condition.

## Rank 14

Every nonempty open subset of the cofinite reals has continuum cardinality
and the cofinite topology. Thus it is homeomorphic to the whole space, which
is contractible. Indeed, for an injection g from the unit interval into the
space, put H(0,x) = x and H(t,x) = g(t) for t > 0. Each fibre is a closed
singleton together with at most one closed time slice. Thus the space is
locally contractible and hence LC. It is T₁, and no interval embeds in an
infinite cofinite space. The cofinite family already has the two latter facts.

## Ranks 2, 16, 34 and 287

Attach a copy of [0,1] at 0 to each point of the cofinite reals C. Use
the quotient topology on the disjoint sum of C and the intervals. This
adapts the idea of [cofinite whiskers](../../content/spaces/cofinite-whiskers/index.md)
to intervals. The base C is a closed subspace. Shrinking each attached
interval to its base point is a strong deformation retraction. For continuity,
the product of the quotient map with the identity of the unit interval is
quotient since the interval is locally compact Hausdorff. The same argument
on cofinite open subsets of C with arbitrary short initial intervals attached
gives a basis of contractible opens at base points. Away from C use ordinary
intervals. Thus the space is LC¹, contractible, simply connected and rationally
acyclic.

For base points x ≠ y, omit the entire interval at y, including y. This
gives an open set containing x. Its closure misses all positive points on y's
interval, so y lies outside the interior of the closure. Regularization
therefore separates x from y. A point off the base has arbitrarily small
closed interval neighbourhoods away from any other given point. This gives
disjoint open neighbourhoods for the remaining pairs, which also suffices
for semi-Hausdorffness.

An injective path with endpoints in C stays in C. Otherwise a component of
the preimage of a positive attached interval has both ends mapping to its
base point, since that entire closed interval is closed in the space. No arc
joins two distinct base points, since none embeds in C. Distinct points
are nevertheless joined by injective paths, by concatenating the appropriate
segments and an injective path in C, or just using a single interval.
An injection of the interval into C with prescribed distinct endpoints
exists by cardinality and is continuous by closedness of its fibres.
Every interior point of an attached interval is a cut point.

## Ranks 5, 8, 11, 127 and 172

Replace 0 in [0,1] by a countably infinite set F with the cofinite
topology. Give (0,1] its ordinary topology as an open subset. The basic
opens at F are V ∪ (0,ε), where V is a nonempty cofinite subset of F.
Write r for the continuous radius, zero on F and the identity elsewhere.
This is T₁. Each such basic open contracts to a positive a < ε by setting
H(0,x) = x and H(t,x) = (1−t)r(x) + ta for t > 0. At time zero over F,
nearby positive values are arbitrarily small by continuity of the radius,
and the points at time zero can be restricted to the desired neighbourhood.
Thus there is a basis of contractible opens. In particular the space is
locally simply connected and LC¹.

The closed subset F is irreducible with no generic point. Every neighbourhood
at a point of F has two distinct points of F and is non-Hausdorff. An
injective path joining two such points would attain every sufficiently small
positive radius twice, or be contained in the countable set F. Both are
impossible. Hence local injective path connectedness fails, and so does
local arc connectedness.

The diagonal is Gδ. First intersect the countably many open conditions
|r(x)−r(y)| < 1/n for positive n. Then exclude each remaining ordered pair
of distinct points of F by the open complement of its singleton. In
particular points are Gδ. Every open set is Fσ as well, by writing its
positive part as a countable union of closed subintervals bounded away
from zero and its remaining part as a countable union of closed singletons.

## Rank 20

Attach ordinary intervals to all points of the preceding space just as
for C. The same proofs give semi-Hausdorffness and a basis of contractible
opens. Every neighbourhood of any point of F still contains at least
two members of F. An injective path between them would have to stay in
the base, where this has already been ruled out.

## Ranks 44 and 104

Use countably many copies of the [telophase interval](../../content/spaces/telophase/index.md),
all attached at the ordinary endpoint to a common o. An open neighbourhood
of o has open trace on each interval and contains all but finitely many
whole intervals. A basis at o consists of tails of whole intervals together
with short initial intervals on each of the finitely many remaining arms.
They are contractible by scaling every radius towards zero. Continuity
at o follows since each of these basic neighbourhoods stays inside itself
under scaling. At a double endpoint at time zero, the contraction is
continuous by the same argument as for F above. Every other point has a
basis of ordinary interval neighbourhoods.

The space is k₃. A subset which fails to be closed at any point away
from o has a witness in an ordinary interval chart, consisting of a
convergent sequence and its limit. The same holds at o if the failure
occurs in any one arm. Otherwise such a subset missing o and accumulating
there must meet infinitely many arms. Taking one member in each of those
arms and adjoining o gives an embedded convergent sequence witnessing
failure of closedness. No injective path joins the two endpoints of any
one arm, by the intermediate value theorem applied to its radius extended
by zero on the other arms. Every neighbourhood of o contains both endpoints
of some arm.

## Ranks 6, 7, 15, 22, 89, 116, 126, 140, 334 and 440

Let B be the ordinary closed three-dimensional ball with centre o. On
the same set let Y have precisely the ordinarily open sets which either
omit o or have countable complement. This defines a topology. Off o it
is the ordinary topology. The space is T₁. Every open neighbourhood of o
is dense, so no proper regular open contains o. In particular the space
fails semi-Hausdorffness and R₁.

Every continuous map f from a compact Hausdorff K to Y is continuous
to B. To see this let D consist of the points mapping away from o.
The restriction g from D to B minus o is ordinarily continuous, with
compact inverse images of all countable compacta, since these compacta
are closed in Y. For closed E in D, let a sequence in g(E) converge
in B minus o to y. The sequence and its limit form a countable compact
set P. The compact set E ∩ g⁻¹(P) has closed image containing the
sequence, so y belongs to g(E). This proves g closed, by metrizability.
Its fibres are compact. Therefore inverse images of compact sets are
compact. Indeed, for each fibre choose a finite subcover from a given
cover, and use closedness of g to obtain a whole neighbourhood of the
corresponding point whose inverse image is covered by the same finitely
many sets. Now use compactness on the target. In particular every closed
subset of B missing o has compact preimage under f, closed in K. Closed
subsets containing o were already closed in Y.

Consequently Y is k₂-Hausdorff and has unique sequential limits.
Nevertheless a closed segment of B missing o is a nonclosed compact
Hausdorff subspace of Y, violating weak Hausdorffness. A retraction of
Y is an ordinary continuous self-map of B by applying the compact test
to the composite B → Y → Y. Its range is ordinarily compact and hence
closed in Y if it contains o. If the range omits o, it is metrizable.
A countable neighbourhood base at the image of o implies that all but
countably many points map to this same image. Ordinary continuity and
density make the map constant. This proves that every retract is closed.

Basic neighbourhoods of o are complements of countable compact sets P
missing o. Each is injectively path connected. For two points choose
an intermediate vertex avoiding their line and all lines through either
point and a point of P. The two straight segments then work. Such
neighbourhoods are simply connected too. Each loop is ordinarily
continuous by the compact test. Approximate it uniformly by a polygonal
loop in B with error smaller than the distance from its compact image
to P, keeping a chosen basepoint fixed. Straight interpolation avoids
P. Cone the polygon to a point of the open ball avoiding the countably
many planes through an edge and a point of P. In a degenerate case use
any plane containing that edge and point. No cone triangle contains a
point of P, since the edge itself misses P. Countably many planes
cannot cover an open ball. This gives a filling, continuous also in Y.
When P is empty simply cone in B. Off o use convex ordinary neighbourhoods.
Thus the space is locally simply connected, LC¹ and locally injectively
path connected. No embedded arc can join o to another point, since
every neighbourhood of o meets each nondegenerate subarc away from o.

## Ranks 18, 64, 72, 204, 508, 531, 805 and 846

Let E be the Hawaiian earring based at its common point b. Form the
ordinary cone on E and identify its apex to the base point (b,0), calling
the resulting point p. The quotient X is compact metrizable. In the model
E × [0,1], the only nontrivial equivalence class is E × {1} ∪ {(b,0)}.
Its complement is an open subspace with the product topology. A basis
at p consists of images of the union of a low collar V × [0,ε) with
the upper collar E × (1−ε,1], with V open about b and ε < 1/2.
Compactness of E supplies uniform upper collars. V can be chosen path
connected. These neighbourhoods and ordinary product charts prove local
path connectedness. X is path connected by the cone lines. Hence it is
arc connected and locally arc connected by Hausdorffness. It is T₁ and
therefore both R₀ and a d-space.

Every point has a neighbourhood contracting in X. Away from p, push a
product chart up the cone. At p first push the upper collar to the apex
while fixing the low collar. Next push the low collar to the apex, moving
the collapsed upper collar along with (b,0). Each stage agrees on the
two copies of p. Continuity follows by the closed pasting lemma on the
images of the collars, relatively closed in the basic neighbourhood.
The low collar embeds there, and the upper collar is an ordinary cone
neighbourhood. This proves semilocal contractibility and hence semilocal
simple connectedness.

The image B of {b} × [0,1] is an embedded circle, a retract by the
height coordinate modulo endpoints. Each neighbourhood of p contains a
whole base circle C of E. Any filling of C in X has to contain B. To
see this, project E onto C by collapsing the remaining circles to b.
It induces a retraction onto the cone disc of C with centre and one
boundary point identified. In the ordinary closed disc before identification
write D for the radius joining these two points. For any interior point
z outside D, the map w ↦ (w−z)/|w−z| on the punctured disc has boundary
degree one. Divide this map by its value at the point of D of the same
distance from the centre as w. The divisor extends over the disc and
has degree zero on the boundary. The resulting map is constant on D,
so descends to the identified disc with z removed. Composing with the
retraction is defined on X minus z, since z has a singleton fibre.
Thus a filling missing z would give a degree-one circle map extending
over the disc, an impossibility. The compact filling image is closed,
so it contains the closure of the whole disc interior off D, including
B. Consequently a simply connected neighbourhood of p would contain
the essential circle B. No such neighbourhood exists, and in particular
there is no contractible neighbourhood at p.

The infinite cyclic covering induced by height consists of copies of
the ordinary cone indexed by the integers, each apex glued to the next
base point. This follows either from the pullback of the real-line cover
of the circle or directly from the collar charts. It is connected and
every loop lies in a finite subchain by boundedness of its lifted height.
A finite subchain contracts by successively shrinking its first cone
onto its apex, fixing the remainder. The covering is thus simply connected
and the fundamental group of X is infinite cyclic. Finally X is
finite-dimensional. Off p, take the closed strips of heights in
[1/n,1−1/n] together with the closed pieces over points of E at distance
at least 1/n from b and of height at most 1−1/n. These pieces embed in
ordinary three-space. They and the singleton p give a countable closed
cover, so the countable closed sum theorem in metric spaces gives
dimension at most three.

## Ranks 296 and 621

Attach a copy of [0,∞) to every point of X at radius zero, with the
same quotient topology as for the cofinite example. All points are cut
points. Short initial segments on the rays together with arc connected
opens in X give a basis of arc connected opens. The result is Hausdorff,
as seen using the projection to X and the real-valued ray coordinates
extended by zero. Every neighbourhood at p still contains one of the
base circles C. Any filling still contains B. Indeed the projected
filling contains each z above. For any attached point on the ray over z
to be reached from the base, a path in the filling must pass through z.
Thus the original filling also contains every such z and hence all of B.
The retraction to X preserves essentiality of B.

## Additional consequences of the split endpoint and the cofinite examples

* Ranks 111, 132, 432 and 781. The countably split endpoint example
  is locally contractible and T₁. The tails of an enumeration of F are
  nonempty compact saturated sets with empty intersection, so it is
  not well-filtered.
* Ranks 402, 577, 625 and 896. In the cofinite example with attached
  intervals C remains closed and irreducible, with no generic point.
  The tails of any sequence of distinct base points again violate
  well-filteredness. The local contractions and the paths used for
  rank 34 work in each cofinite open with short attached intervals.
* Ranks 177, 352, 411 and 739. On the countably split endpoint example
  attach an ordinary interval joining each pair of distinct points, again
  with the final topology. Each finite union of these closed edges
  is an embedded finite graph, since on a finite vertex set the induced
  topology is discrete and open traces on finitely many edges can be
  extended by arbitrary compatible open traces on the others. Thus the
  space is arc connected. At a base point choose a contractible open in
  the base and short initial or final segments of length less than a
  third on every incident edge. This gives contractible basic opens.
  Within any such neighbourhood at F no injective path joins distinct
  members of F, as excursions into these short segments must return to
  their single attachment point.

## Radial modifications of the ball

Ranks 77, 102, 118, 122, 223, 317, 357, 470, 476, 504, 637, 672,
707, 743, 770 and 920 follow from this variant. Keep the off-centre
topology on B. Allow complements of open neighbourhoods of o to be
any ordinarily closed sets missing o and contained in countably many
rays from o. All countable compact subsets missing o stay closed.
The compact test and closed retract proofs above carry over, since
the complement of any countable union of rays is dense. A sphere
of positive radius about o strictly inside B is compact Hausdorff
and nonclosed. The density argument also implies every neighbourhood
of o is dense, so no neighbourhood at o is Hausdorff. There are no
two distinct off-centre points in an irreducible subset, since they
have disjoint opens. Hence every irreducible subset is finite and
thus a singleton by T₁, giving sobriety.

There is a basis of star-shaped opens at o. Extend each excluded closed
set radially outwards to the boundary. The result is closed since the
original set has positive distance from o. Linear contraction is continuous
at o since the new basic opens stay inside themselves under this
contraction, and elsewhere by ordinary continuity. Thus there are
contractible open bases. On a finite union of radial segments the
topology is unchanged, since ordinary closed subsets there missing o
can be deleted. Routing through o on two distinct rays gives embedded
arcs, while on a single ray use the ordinary subsegment. This proves
both arc connectedness and local arc connectedness.

Every compact subset is ordinarily compact. This holds immediately
when o is omitted. For a compact K containing o and an ordinary limit
point y ≠ o, take a sequence in K away from o converging to y.
The sequence with y is a closed ordinary compact subspace in this
topology, so its intersection with K is compact and contains y.
Thus K is ordinarily closed. Intersections of two compact subsets
are therefore compact, giving coherence. Every self-map is ordinarily
continuous by the compact test, so has a fixed point by Brouwer's
theorem. In the strong Choquet game the second player can wait while
every marked point is o. If this continues indefinitely the intersection
contains o. At a different marked point the player starts the usual
nested closed ball strategy in the ordinary punctured ball, taking
closures away from o. Finally the preceding sphere tests closed on
all compact Hausdorff domains by the compact test, so the space
fails k₂.

### Ranks 125, 267, 341, 520, 881 and 894

Attach rays at every point as for rank 296. Again this gives a cut-point
space, locally arc connected, arc connected and locally contractible.
The base is closed, retaining its non-Hausdorff neighbourhoods at o
and the nonclosed compact sphere. The sphere also shows failure of
the Fréchet–Urysohn property, since all its sequences converging in
the base converge ordinarily. Semi-Hausdorffness follows by the
attached-ray argument. The projection to the base and all the individual
ray coordinates, extended by zero, distinguish points. For two maps from
a compact Hausdorff space, intersect the closed coincidence sets on these
coordinates to obtain k₂-Hausdorffness.

For a retraction its fixed set is closed on each attached ray, by the
compact test for equality restricted to finite segments. On the base
its fixed set is ordinarily closed by the same argument tested on B.
If it contains o this suffices. If o maps off the base, the positive
coordinate of its image has that same constant value off countably
many radial segments and hence everywhere on the base by ordinary
continuity. There are then no fixed points on the base. If o maps to
a different base point y, the projected map on the base is similarly
constant y, so at most y can be fixed there. This proves closedness
on the base in every case. The final topology gives closedness in
the entire space.

### Ranks 62, 227, 581, 722 and 962

In the ordinary cube [0,1]³ let o = (0,0,1) and write r for the projection
to the bottom face H. At o take a basis of cylinders |r(x)| < ε with
an ordinarily closed subset away from o supported on countably many
rays from o deleted. Elsewhere keep ordinary neighbourhoods. The compact
test, coherence, star-shaped contractible basis, local arcs and global
arcs work as for the radial ball.
The map r is continuous into H, a nonclosed retract since each of
these cylinders meets H off the deleted rays. The punctured cube is
an open dense Baire subspace, giving the Baire property of the whole.

### Ranks 174, 304, 355, 550, 644, 747, 785, 895, 984 and 1000

Use infinite-dimensional separable Hilbert space with its ordinary
topology away from 0. At 0 require open neighbourhoods to have ordinarily
closed σ-compact complement missing 0. Such complements are meagre
by Baire's theorem and the empty interior of compacta. Every open
neighbourhood of 0 is therefore dense, obstructing semi-Hausdorffness
and local Hausdorffness, and 0 is not Gδ. Radial saturation P ↦ [1,∞)P
preserves closedness by the positive lower bound on norms in P, and
preserves σ-compactness. As in the ball this gives a star-shaped basis
and local contractibility. On a finite union of closed bounded radial
segments the ordinary topology is unchanged, giving local arcs.

Every countably compact set K is ordinarily compact. Otherwise in the
metric topology pick a sequence in K without cluster point in K.
If K omits 0 this is already impossible. If K contains 0, any ordinary
limit outside K would be nonzero and a subsequence with that limit
would form a closed compact subspace in the coarser topology. Intersecting
it with K shows the limit belongs to K after all. With no ordinary
cluster point anywhere we have an infinite closed discrete sequence
missing 0 after discarding 0. This is still closed since it is σ-compact,
and contradicts countable compactness. Ordinary compact subsets are
closed and carry their ordinary topology, since all their ordinarily
closed parts are closed in the coarser topology. Thus the space is
strongly KC and has a KC square.

### Rank 853

On the ordinary closed three-ball require every nonempty open to have
countable ordinarily closed complement, at all points alike. It is
hyperconnected and T₁, hence nonsober. Every convergent sequence converges
ordinarily, since otherwise a subsequence with compact closure missing
the claimed limit can be chosen by ordinary sequential compactness.
Consequently paths and loops are ordinarily continuous, and the polygonal
filling argument above gives a basis of simply connected opens.

## Ranks 28, 270, 490 and 634

Start with an ordinary line. At each positive integer stage, attach
a fresh half-line [0,∞) at every point of the preceding stage, by
identifying its origin with that point. Give the increasing union
the tree path metric. Every two points lie in a finite stage, where
the unique geodesic joins them through finitely many line segments.
All earlier distances are unchanged, so the union is a real tree.
Every point cuts off a fresh ray and its descendants from the rest,
as the two sides are open after deletion by the path metric. The
whole tree and all its metric balls contract by moving points along
the geodesics to the chosen centre, continuously by the tree distance
formula. Each finite stage is closed, since later points off it have
strictly positive distance from their attachment stage, and has empty
interior because of the next attachment. Thus the space is meagre
in itself. In the strong Choquet game the first player can avoid
the next closed stage at every move and force empty intersection.

## Ranks 99, 315, 389, 738, 797, 874, 934 and 944

Take the real vector space E of finitely supported vectors on an infinite
index set A, with its usual Euclidean norm. Write E(J) for vectors supported
on J. Let the proper closed sets be the ordinarily closed subsets of some
E(J) for small J, where small means finite, countable or of size at most
the continuum as specified below. Assume A is larger than the bound.
This is a topology by closure of the ideal under finite unions. It
induces the ordinary topology on each small coordinate space. Every
nonempty open set is arc connected. Given two distinct points, use a
two-segment broken line with intermediate vertex the unit vector at a
fresh coordinate outside the supports of the points and the omitted
closed set. Its interior lies outside the supporting space, and it
embeds since only finitely many coordinates occur. Every two nonempty
opens meet. Hence all continuous real-valued functions are constant,
giving the F-space, strongly zero-dimensional and basically disconnected
properties.

* Ranks 99 and 738. Use countable J and |A| equal to two to the continuum.
  The space has that cardinality. In a discrete subset an open set
  isolating a member forces all the rest into one E(J), which is
  second countable. Thus the spread is countable.
* Ranks 315 and 797. Still using countable J, all compact subsets are
  ordinarily compact. In fact the intersection of a compact set with
  any E(J) is compact, and every sequence uses only countably many
  coordinates. Thus every sequence in it has an ordinary convergent
  subsequence with limit there. The set of all unit coordinate vectors
  is ordinarily closed and therefore tests closed on all compacta, yet
  fails to be closed in E since it has full support. Both k₁ and k₃ fail.
* Ranks 389 and 874. Use small J of cardinality at most the continuum,
  with larger A. A set of size at most the continuum lies in a proper
  closed E(J), so cannot be dense. In a single E(J) of uncountable
  dimension the unit coordinate vectors are an uncountable closed
  discrete set, also closed in the entire space.
* Rank 934. Take finite J and |A| greater than two to the continuum.
  Any countably infinite set of distinct unit vectors is dense.
* Rank 944. Use |A| greater than the continuum. For proper closed sets
  containing zero allow |J| at most the continuum. For proper closed sets
  missing zero allow only finite J. This still defines a topology,
  preserves the ordinary topology on every finite coordinate space and
  leaves every nonempty open arc connected by the same proof. It is
  extremally disconnected since all nonempty opens are dense. Only zero
  has the property that its every open neighbourhood has second countable
  complement. Indeed given a nonzero vector choose an uncountable J of
  size at most the continuum missing a coordinate where that vector is
  nonzero. The closed set E(J) omits this point and contains an uncountable
  discrete subspace, the unit vectors. Each such vector is isolated
  among them by deleting the others together with zero. Thus zero is
  fixed by all homeomorphisms and its singleton orbit is not open.

## Rank 796

Chain countably many copies of one of the preceding hyperconnected arc
connected spaces by identifying the right distinguished vertex of each
block with the left distinguished vertex of its successor. Choose the
two vertices distinct in each block. Add two points p and q at the far
end. An open set has open trace on each block and if it contains either
end it contains all but finitely many entire blocks. Every continuous
real map is constant by the overlapping blocks and density of their
union.

Open arc connected neighbourhoods exist in each block away from
vertices. At shared vertices join open pieces of the adjacent blocks
omitting their other vertices. At either end take a tail of blocks,
omitting its first left vertex and the other end. This too is arc
connected. Consecutive embedded arcs along blocks can be concatenated
through the vertices using intervals of length decreasing geometrically,
with the chosen end as limit. The chosen neighbourhood has exactly
the tail topology at the end. At other points openness on each block
gives the usual subspace topology on the concatenated interval, since
only adjacent blocks meet at a vertex and the other vertices may
be omitted when extending the open traces. More explicitly, on each
traversed block extend an open part of its arc to an open set omitting
any unused vertex. On a tail where the entire arc is required take
whole blocks. On unused adjacent blocks containing an included vertex
take the complement of the opposite vertex. These choices give the
required open traces. No injective path joins the ends. It would have
to visit some block since the two ends alone are discrete. On either
side of that visit the path must pass through every sufficiently late
vertex, as deleting it separates the earlier blocks from both ends.

## Ranks 302, 318, 500, 564, 589, 815, 835 and 837

Attach a half-line to each point of the indicated base by the same
quotient as for rank 296. Each resulting space is a cut-point space,
deformation retracts to the base, and preserves local arc connectedness
or local contractibility when the base has it.

* Ranks 302 and 318. Use the telophase interval. An injective path between
  doubled endpoints cannot leave the base and is impossible there.
  The original sequence approaching both endpoints still has two limits.
  In fact attaching rays to any T₁ base produces a semiregular space.
  At base points take basic opens consisting of an open part of the
  base and precisely an initial open segment of finite positive length
  on each corresponding ray. No additional base point lies in the
  interior of their closure, since its whole positive ray is disjoint
  from the closure. No positive endpoint of a chosen segment lies in
  that interior either. Off the base use ordinary open intervals
  bounded away from zero.
* Ranks 500 and 837. Use the wedge of a circle with the telophase
  interval attached at its ordinary endpoint. The interval part
  contracts to its attachment by scaling both endpoints, so the space
  has the homology of the circle and Euler characteristic zero.
  The duplicated endpoints are still distinct T₁ points with no
  disjoint neighbourhoods. Their shared approach along the interval
  still prevents an injective path between them, by the intermediate
  value theorem applied to the retraction to the interval followed
  by the ordinary radius. This argument is applied after observing
  that an injective path with endpoints on the base cannot leave it.
* Rank 564. Use the Hawaiian earring. Each neighbourhood at the origin
  still contains a base circle that retracts from the whole space, so
  its inclusion cannot be nullhomotopic.
* Rank 589. Use the ordinary circle, retaining its nontrivial rational
  first homology and local contractibility.
* Rank 815. Use the cone on the Cantor set, contractible but failing
  local path connectedness in a chart away from the cone tip. A
  path connected open neighbourhood inside the inverse image of such
  a chart would project to a path connected neighbourhood in it. This
  is impossible since its projection to the Cantor set would have to
  be a singleton.
* Rank 835. Use the cofinite topology on a set of cardinality two to
  the continuum. Attaching the rays preserves this size. An injective
  sequence of base points has multiple limits, contradicting
  k₂-Hausdorffness.

## Ranks 454, 642 and 646

Multiply the countably split endpoint by the real line. This is
second countable, retains the closed cofinite copy without a generic
point and without well-filteredness, and has no Hausdorff neighbourhood
at a split point. It is countable-dimensional. The positive part is
a planar subspace covered by the four zero-dimensional products
obtained by splitting each coordinate into rationals and irrationals.
On the split part decompose each of its countably many line fibres
into rational and irrational parts. It is also subparacompact since
each open is Fσ, by the countable rectangular basis of Fσ opens.
Take a countable subcover of any open cover and express it as the
union of countably many closed pieces each inside a chosen member.
For each such piece use its chosen member and remove the piece from
all the others, giving a cover in which each point of that piece
belongs to exactly one member.

For local arc connectedness take a basic rectangle. Two points
differing in real coordinate are joined by a path in the first factor
and strictly monotone interpolation in the second. For equal real
coordinates and different radii use monotone radial interpolation
at constant height. For two split points at one height, first take
a vertical segment up along the first copy and finish with a segment
up to the endpoint from below along the second copy. Join the upper
and lower levels by the other three sides of a small rectangle in
radius and height. The planar projection of the route is a simple
rectangle with the starting point also its endpoint. Off this point
the projection gives the usual arc topology. Near the doubled ends
restrict to radii smaller than the positive vertical side and heights
between the upper and lower levels. The two vertical pieces there
can be separated by omitting one of the split points. Thus the
route is embedded.

## Ranks 25, 59, 80, 115, 135, 173, 238, 258, 259, 344, 361, 419, 443, 447, 455, 480, 584, 719, 746, 751, 836, 935 and 981

Take a nonseparable Hilbert space E and three noncollinear points
H therein. An ordinarily open set U is open in Y if for each h in
U ∩ H the complement of U is contained in countably many straight
lines through h. This gives a topology, ordinary off H. At a point h
of H, take basic neighbourhoods omitting the other two special points,
deleting an ordinarily closed set supported on countably many lines
through h. These may be made star-shaped by radial saturation, as
in the Hilbert space example above. The restriction to finitely many
bounded radial segments from h in such a neighbourhood has its ordinary
topology. Thus Y is locally arc connected. Any straight segment embeds.
Indeed to extend a relatively open trace, delete the ordinary closed
complement on the segment and all points of H off the segment. From
any hub remaining on the segment the deleted set is supported on
finitely many lines. This proves arc connectedness.

Three open sets respectively containing the three special points have
countable common omission. An omitted point belongs to three lines
through the respective special points, at least two of which differ
and meet in at most one point. Thus for the point-cover game pick
a member covering each of the three points on the first three turns
and enumerate the residual points on the remaining turns. This gives
strategic Rothberger and hence strategic Menger. For ω-covers, always
include the three points in the chosen member. Enumerate its countable
complement. On turn n include also the first n points of every previous
enumeration. Every finite set is eventually covered together, proving
ω-Rothberger.

Every countable ordinarily closed set is closed in Y. Thus every
compact subset of Y is ordinarily compact. A sequence without any
ordinary convergent subsequence would contain a countably infinite
ordinary closed discrete set, still closed and discrete in Y. A
sequence with an ordinary limit outside the compact subset would
contradict compactness by intersecting with the sequence and limit,
a closed subspace retaining its usual topology. Every continuous map
from a compact Hausdorff space into Y is ordinarily continuous. Cover
the domain with closed neighbourhoods mapping away from all but at
most one special point. On each such neighbourhood the image is
ordinarily compact by the preceding observation, so the compact test
argument for the three-ball applies on that image. This proves
k₂-Hausdorffness, and in particular uniqueness of sequential limits.
An ordinary closed ball missing H with nonempty interior accumulates
at every special point. Yet it tests closed on each compact Hausdorff subspace,
since every such subspace is ordinarily compact and the identity
from its ordinary topology to its Hausdorff topology is then a
homeomorphism. Thus k₃ fails. The ball also shows failure of sequentiality
and hence of weak first countability and symmetrizability. At a special
point the second player can keep all points of a play of the W-game
in this ball, preventing convergence.

The open ordinary part has an uncountable discrete subspace with
pairwise disjoint open neighbourhoods. This rules out separability,
hereditary separability and a countable network. No subset covered
by finitely many members of each open cover can contain an infinite
uniformly separated sequence. Such a sequence is closed discrete,
so cover by its complement and the complements of the sets obtained
by deleting any one of its terms. Thus such subsets are ordinarily
totally bounded. In particular Y is not σ-relatively compact, since
it is ordinarily nonseparable. It is therefore neither σ-compact
nor hemicompact. A Markov Menger strategy would give a countable
cover by such relatively compact subsets, taking on turn n the
intersection of the covered sets over every possible current cover.
If a point were omitted by all these intersections the first player
could defeat the strategy one turn at a time. Core-compactness fails
as well since every nonempty open contains an infinite uniformly
separated sequence. No nonempty open is compact.

On turn n, take as a k-cover the complements of singletons from an
ordinary ball of radius 1/(n+1) about a fixed point off H. No compact
set contains such a ball. Any finite selections from each turn fail
to k-cover, since the deleted points together with the centre form
a compact set. This rules out k-Menger and all the indicated stronger
k-game properties. Finally every locally finite family of nonempty
opens is finite since each neighbourhood of a special point is dense.
Thus paracompactness would imply compactness, which has been ruled out.

## Ranks 39, 106, 141, 229, 369, 392, 409, 415, 609, 624, 638, 737, 802, 880, 889 and 960

On any of the connected metric spaces below, coarsen the topology
at a single point o by requiring a countable ordinarily closed
complement for its open neighbourhoods. The result is T₁. In the
Rothberger game take a member covering o initially and cover the
remaining countable set in order. The ω-Rothberger proof above
works with just o. All convergent sequences converge ordinarily,
since a subsequence outside a given ordinary neighbourhood cannot
converge to o. Indeed, pass to an ordinarily convergent subsequence,
or take an infinite closed discrete subsequence, or a constant one,
then omit its countable closure. Therefore all maps from metric
spaces into the result are precisely the ordinarily continuous maps.
All homotopy groups and singular homology are unchanged. Every
retraction is ordinarily continuous. Its fixed set is closed if
it contains o, and otherwise the retraction is constant by the same
countable complement argument as for the ball, since these examples
have no countable nonempty open set.

* Ranks 39, 141, 229, 369 and 960. Use the circle, retaining its
  infinite cyclic fundamental group and first homology.
* Ranks 392 and 409. Use the figure eight, retaining the free group
  on two generators.
* Ranks 415 and 624. Use the two-sphere with its nonzero second
  homotopy group.
* Ranks 609, 802, 880 and 889. Use the real projective plane,
  retaining its fundamental group and first homology of order two.
* Ranks 106, 638 and 737. Use the circle times a nonseparable
  Hilbert space. It retains the homology of the circle, so its Euler
  characteristic is zero. The separated sequence and k-cover arguments
  above apply unchanged in the product metric, ruling out
  σ-relative compactness, Markov Menger and k-Menger.

## Rank 27

On the closed three-ball B choose distinct interior points o and y.
Use the ordinary topology away from o. At o allow as open neighbourhoods
the complements of ordinarily closed sets P missing o and supported on
a finite union of lines avoiding y together with a countable set.
This is a topology. It allows all ordinary countable closed sets to
be deleted at o, so the compact test argument for rank 6 shows all
continuous self-maps are ordinary continuous. Hence they have fixed
points by Brouwer's theorem.

At o restrict to the basis where P contains y. For any two distinct
points u,v of its complement choose an intermediate vertex w in the
open ball so that the broken segment from u via w to v misses P and
its two supporting lines miss y. Indeed, avoid the line through u
and v, the countably many lines from u and v to the exceptional points
of P and to y, and the planes through u or v and a supporting line
of P when that endpoint lies off the line. When it lies on the line,
simply choose w off it, as the endpoint itself is allowed. A countable
union of these lines and planes misses some w. The resulting polygonal
arc embeds because every ordinarily closed piece of it missing o may
be deleted at o. This proves local arc connectedness. But any embedded
arc from o to y would have an open neighbourhood of o missing its last
half. That half would lie in one of the sets P. A short final segment
near y then misses all the finitely many lines, by closedness and
ordinary continuity of the arc. It cannot lie in a countable set.

## Ranks 31 and 109

Take copies of the Hawaiian earring indexed by the integers. Write
xₙ for the common point of the circles of copy n. Require opens to
be ordinary in each copy and to meet the set of xₙ in an upper set.
The latter set is closed and has the Alexandrov upper topology on the
integers. The space is T_D since every other point is closed, and
each xₙ is the intersection of its closed initial segment with an
open final segment of copies. The chain of xₙ is directed without
an upper bound. A closed discrete subset cannot meet this chain,
since every closed set containing xₙ contains the whole lower chain.
An open neighbourhood assignment using the ordinary open complement
of the chain at all points off it therefore has no closed discrete
kernel. Delete the chain and a countable dense subset of each
punctured circle. This leaves a topological sum of totally disconnected
subspaces of intervals, giving a countable dispersion set.

At xₙ take opens consisting of small path connected ordinary earring
neighbourhoods of xₘ in all copies m ≥ n. Two points in one copy
have an arc between them. For different indices i < j, go along a
short arc to xᵢ, then traverse one whole small circle at xⱼ in copy
j, starting the traversal at xᵢ instead of xⱼ. This replacement is
continuous since every neighbourhood of xᵢ is a neighbourhood of xⱼ.
End the traversal at xⱼ and go by a short arc to the desired endpoint.
Choose the small circle distinct from that of this last arc. Omitting
constant pieces gives an injective path. This proves local injective
path connectedness, and the identical argument applies globally.

### A coordinate version of rank 27

In [0,1]³ use o=(0,0,0) and y=(1,1,1). Call a set thin when some
countable subset D of [0,1] contains at least two coordinates of
each of its points. These are the sets supported on countably many
axis-parallel lines. Require the ordinary closed complement P of
an open neighbourhood of o to be thin and to meet some ordinary
neighbourhood of y in a countable set. Thus all ordinary countable
closed sets remain closed. Every map from a sequential space into
this cube is ordinarily continuous. To test an ordinary closed set
F on the image of a converging sequence landing in F, select an
ordinarily converging subsequence by compactness. Its terms together
with their ordinary limit form a countable closed subset of F, so
the mapped limit belongs to F. This proves the fixed-point property
as above and gives the same obstruction to embedding an arc to y.

In an open neighbourhood W of o missing y, any x can be joined to
a fixed diagonal (d,d,d) with d outside the countable set D for
its complement. First move one coordinate a little staying in W
to put its value outside D, then do this with the second coordinate.
One can now move the last coordinate to d since two coordinates
remain outside D. Then move the second to d, and finally the first.
This gives a polygonal path with thin image. Connect two points by
such paths and use loop erasure in the ordinary cube to extract an
arc. Each ordinary closed subset of the arc is thin and compact
missing y, hence closed in the modified cube. Thus the arc embeds.

## Rigidity by attached trees

Let K be a nonempty path connected T₁ space. Assign to each point x a
distinct infinite cardinal λ(x) greater than |K|. Attach λ(x) new rays
at x. Repeat this procedure for all newly added points at the next
stage, using fresh cardinals greater than all previous ones. There is
no size obstruction since at each finite stage only a set of points
has been added, so a larger set of cardinals can be chosen. Give the
tree over each x its path metric, and use the quotient topology of K
and all these rooted trees identified at their roots. Call the result
R(K). For metric K one may instead use the metric obtained by adding
the distances to the two roots and the distance in K for points in
different trees.

Each tree contracts to its root while fixing it by geodesic
interpolation, so R(K) strongly deformation retracts onto K. Continuity
in the quotient model follows from the product quotient property
with a compact interval. In the metric model, continuity at the core
follows since the distance to any given core point only decreases.
Deleting a point x gives exactly λ(x) components. Each of its new
rays with descendants is an open connected part separated from the
remainder after deletion, since the core is T₁. Off the core there
is one further connected part towards the root, and on the core at
most |K| further components, all meeting K. Thus every homeomorphism
fixes every point. All points are cut points.

The projection onto K and the individual projections onto each
rooted tree collapsing all other trees and K to its root are
continuous and distinguish any two points. Thus Hausdorffness is
preserved. If K is arc connected the same holds in R(K). To join
points in different trees extend a core arc by the two root segments.
On this union the core projection and the two tree projections
separate points into the product of an ordinary arc and two trees,
so the continuous injection is an embedding. The argument works
in basic opens over open arc connected subspaces of K with short
root balls attached, giving local arc connectedness when K has
that property. In the metric model one can choose a single radius
for the root balls. Likewise these neighbourhoods retract by the
same contraction, preserving local simple connectedness. Every
nonempty open contains an infinite uniformly separated set inside
a single tree. Projecting onto that tree rules out compact
neighbourhoods. Points at distance one along continuum many
new rays at a point form a closed discrete subset.

### Ranks 50, 95, 216, 236, 239, 306, 350, 424, 465, 492, 543, 656, 812 and 914

Use the metric version with K a countably infinite product of
two-spheres. K is simply connected with a basis of simply connected
opens, using small spherical caps in finitely many coordinates
and simultaneous loop contraction in the remaining coordinates.
Every neighbourhood of every point of K contains an entire
coordinate sphere based at that point. It is a retract by
projection, so no such neighbourhood contracts even in the whole
space R(K). This disproves semilocal contractibility and hence
LC, weak local contractibility and local contractibility. The
coordinate spheres represent infinitely many independent integral
second homology classes by their retractions and the constancy of
every other coordinate on each sphere. The space is well-filtered
by Hausdorffness.

### Ranks 97, 269, 295 and 779

Instead use the ordinary cone on a product K of continuum many
two-spheres. This compact Hausdorff cone is contractible and has a
basis of simply connected opens by cone neighbourhoods of the tip
and product charts elsewhere. It fails LC on the base since inside
a collar missing the tip every neighbourhood contains one of the
coordinate spheres as a retract of that collar. Its cardinality is
two to the continuum. The product contains a cube of continuum many
unit intervals, hence contains the Stone–Čech compactification of
the naturals. Indeed, the continuous functions to the unit interval
on this compactification separate points and number only continuum,
since determined by their restrictions to the naturals.

### Ranks 36, 40, 171, 207, 254, 313, 374, 418, 489, 542, 651, 736, 742, 898 and 986

Let T be the rigid metric space obtained from the circle. Take its
product with an Alexandrov space P. If all elements of P lie in one
comparability component of its specialisation preorder, the fibres
over T are exactly these components in the product. Every homeomorphism
induces a homeomorphism of T by the quotient projection. Thus it
acts fibrewise. The product is nowhere locally compact by projection
onto T. For each P below, comparable points have a path between them
by jumping from a lower point to a higher one immediately after time
zero, or reversing such a path. Hence these P and their basic principal
upper sets are path connected. Their products with T are injectively
path connected and locally so. Work in a rectangle with arc connected
nontrivial base. Interpolate along a base arc if the two base points
differ and use a path in the other factor. If just the fibre points
differ, travel out and back on a short base arc using the two fibre
values for the two legs. For comparable fibre values use the lower
one at the turning time. This makes a continuous injective path.

* Ranks 40, 207, 254, 374, 651, 742 and 898. Take the
  indiscrete pair as P. The homeomorphism group consists of independent
  swaps of the fibres, of exponent two. This product fails T₀,
  hence also T_D and the d-space property. The fibre contracts to
  either point, so the homology is that of a circle and the Euler
  characteristic is zero.
* Ranks 171 and 313. Duplicate only one point of T on its core
  circle, giving both copies exactly the inverse images of the
  ordinary neighbourhoods in T. Again the quotient T is rigid,
  so only the transposition survives. The projection to T preserves
  absence of compact neighbourhoods. Lift arcs in T, choosing either
  copy at will, to join points with distinct projections. Join the
  two copies by traversing the core circle once, starting on one
  copy and ending on the other. This is continuous by the definition
  of the topology.
* Ranks 418 and 986. Take the Sierpiński pair. The product is rigid
  and fails R₀. Its singleton homeomorphism group is topological.
* Ranks 36, 489 and 542. Take the upper topology of the integers.
  Every fibre automorphism is a translation. Its translation number
  as a function on T is lower semicontinuous by continuity of the
  image of the zero section, and upper semicontinuous by using the
  inverse. Thus it is constant by connectedness. The homeomorphism
  group is infinite cyclic. The compact-open topology has only upper
  sets of translation numbers as opens, and the nonnegative numbers
  form an open by evaluating at one point. Inversion is discontinuous.
* Rank 736. Take the nonpositive integers with their upper topology.
  The chain is rigid and has no minimal element, so the product is
  rigid and has no closed point. Jumping immediately to the top
  contracts the chain, giving vanishing Euler characteristic again.

### Ranks 131, 234, 582 and 832

Use the real line with integer translations, or the circle with its
antipodal involution. Make the metric tree attachment equivariantly
by giving each orbit of points its own valence and repeating identical
attachments over the orbit. Distinct orbits still have different
valences. A homeomorphism must induce a translation by an integer,
respectively an antipodal power, on each point. The group element
so obtained is locally constant since the base projections vary
continuously and the possible displacements are discrete. Thus it
is constant by connectedness. For the line this gives exactly the
infinite cyclic group and a metrizable arc connected space. For the
circle it gives the order two group acting without fixed points.

For an uncountable group of exponent two, start instead with the
rigid tree R({p}) and attach at p countably many pairs of further
identical rooted trees, using disjoint new valences off their roots
for different pairs and different positions in each tree. Every point
has at most two possible images, forced by valence, so every
homeomorphism squares to the identity. The independent interchanges
of the pairs yield uncountably many homeomorphisms. All points remain
cut points.

### Ranks 194, 404, 405, 423, 486, 499, 522, 711, 756, 831 and 858

Use the quotient topology in the attachment construction.

* Ranks 194, 404, 405, 711, 756 and 831. For K take the product
  of the countably split endpoint with the circle. It is arc connected
  and locally so by the rectangle argument for rank 454. It has the
  homotopy type of the circle by contraction of the split interval.
  Its closed infinite cofinite subspace F in a single slice survives
  as a closed subspace. Thus the resulting T₁ space is not quasi-sober,
  sober or well-filtered. It is semi-Hausdorff by the attached-ray
  argument for rank 2, using the entire tree at the omitted point.
* Rank 499. Use the telophase interval as K. Its two ordinary closed
  interval copies are compact, with noncompact intersection.
* Ranks 423, 486 and 522. Use the open long ray as K. Each bounded
  closed initial segment of positive length is an ordinary compact
  interval, since it is a separable linear continuum with endpoints.
  Thus K is arc connected and locally so. It is countably compact
  since every countable subset is bounded, yet noncompact since its
  open initial segments cover it without a finite subcover. The
  corresponding neighbourhood assignment cannot have a closed
  discrete kernel. This passes to R(K) since K is closed, extending
  the opens to the whole space and assigning the complement of K
  off K.
* Rank 858. Use the cube of rank 62. The nonclosed retract persists
  by composition with the core retraction.

## Ranks 55 and 114

Double each nonzero point of the real line, keeping the origin
single. Use the inverse images of ordinary opens for the topology.
The origin is a cut point. The space is R₀ but fails T₁ since
the two members of each pair have identical neighbourhoods. Every
infinite subset contains a member of such a pair, hence has the
other member as an accumulation point. The projection to the line
is continuous and unbounded.

## Ranks 49, 224, 263 and 485

Use the Prüfer surface with boundary. To the open upper half-plane
add a copy Lₐ of the real line for each real number a. The union of
the upper half-plane and Lₐ is an open chart, identified with the
closed upper half-plane by sending (s,t) for t > 0 to (a + st,t)
and (s,0) to s on Lₐ. The charts agree topologically on their
overlaps. This space is Hausdorff. Two points of distinct boundary
lines have disjoint wedges about them by taking bounded slope
intervals and sufficiently small heights. It is locally compact
by the charts. It is arc connected by joining points via the
interior. The points of slope zero on all boundary lines form
a closed discrete set of cardinality continuum.

Any finite nonempty union of charts is acyclic by Mayer–Vietoris
applied inductively, since the intersection with each further chart
is the open upper half-plane. The image of a finite singular cycle
is compact and so lies in such a finite union. Hence the whole
space is acyclic and has finitely generated homology. For rank 49
attach a single closed interval at an interior point, retaining
local compactness and the closed discrete subset. Each interior
point of the attached interval is a cut point.

## Ranks 63, 379 and 906

* Rank 63. Take two copies of the real line times the Sierpiński
  pair, wedged at a point in the closed layer of each. The wedge
  point is a cut point and the space is not R₀. The rectangle
  argument for rank 418 gives local injective path connectedness.
  At the wedge point use the union of basic rectangles in the two
  pieces, joining points in different pieces through the wedge.
* Rank 379. Attach to a circle at a point p a Sierpiński pair by
  identifying its closed point to p. Its other point is an open
  singleton. Removing p disconnects the space. The circle is a
  retract, so first homology is nonzero.
* Rank 906. The topological sum of a figure eight and a singleton
  has Euler characteristic zero, an isolated point and a basis of
  arc connected opens.

## Ranks 65 and 67

Modify the real tree of rank 28. Start with [0,1] and attach new
rays at each point except 0 at every stage. Then 0 remains a leaf.
Split it into a countably infinite cofinite set F, taking basic
opens there to be nonempty cofinite subsets of F with a punctured
metric ball about 0 adjoined. Keep ordinary open sets off F.

Each such basic open contracts towards any chosen ordinary point
inside it, following the geodesics at constant speed. Write r for
the projection collapsing F to 0. Start geodesics of points in F
at 0, using the original points at time zero. At positive times the
homotopy lands off F since 0 is a leaf. Its composite with r is the
continuous metric interpolation. At time zero over F also restrict
to the desired cofinite open trace. This proves continuity, hence
local contractibility and LC¹. The same construction contracts the
entire space. No open set lies in a compact subset since its projection
contains a small ordinary ball with infinitely many points uniformly
separated on fresh rays.

An injective path between two members of F would contain an ordinary
point z by cardinality. Pick an interior point u of the geodesic from
0 to z. Its removal disconnects 0 from z in the tree. The projected
path must therefore attain u twice, forcing the original path to repeat
the same point. Thus the space fails injective path connectedness
both globally and locally at F.

## Ranks 69, 209, 479, 888, 890 and 992

The pinched earring cone X of rank 18 has the integral homology of
its circle B. To check this, cover X by the union of the low and
upper collars of p, now using the full earring in the low collar,
and the open middle E × (0,1). The first open retracts by deformation
onto E at the base, the second onto E in the middle, and the overlap
onto two copies of E. In positive degrees the Mayer–Vietoris map
from the overlap into the sum of the two opens is invertible. Its
first component is projection onto the low copy and the second is
the negative sum. In degree zero it has cyclic kernel and cokernel,
giving H₁ and H₀ both infinite cyclic. The height retraction then
shows the inclusion of B induces an isomorphism on homology.


* Rank 69. Thus X has vanishing Euler characteristic. It is semilocally
  contractible. It is not LC at an intermediate point on B, since in
  the product chart E × (0,1) each neighbourhood of the point contains
  an entire earring circle in the corresponding slice, a retract of
  this chart.
* Rank 209. Apply the metric tree attachment R(X) above. This gives
  nowhere local compactness and retains semilocal contractibility,
  by first contracting the root balls to their roots. It still has no
  simply connected neighbourhood at p. As for rank 296, a projected
  filling reaching a point z of the cone disc forces the original
  filling to pass through z, since removing z disconnects the tree
  over z from the core. The essential circle B must again be contained
  in every such filling.
* Ranks 479, 888 and 890. Consider the finite presentation complex D
  with generators a,b and relations a⁵ = b³ = (ab)². Its integral
  homology is that of a point. The cellular boundary from degree
  two to degree one has columns (5,−3) and (−2,1), with determinant
  −1. The loop a is essential. Indeed, take c = (135), d = (12)(34)
  and send a to dc and b to the inverse of c. These permutations
  satisfy the relations since dc is a five-cycle.

  Glue D to X by identifying the a-circle to B, obtaining Z. This
  is compact metrizable and locally path connected. To see the latter,
  the quotient of the disjoint sum is closed and has a locally path
  connected source. For each point in an open set the union of the
  open path components upstairs meeting its fibre contains the fibre,
  so its image contains a neighbourhood of that point and lies in one
  path component downstairs. Z is therefore locally arc connected,
  and arc connected by path connectedness and Hausdorffness.

  The inclusion of D in Z induces an integral homology isomorphism.
  Indeed (D,B) and (Z,X) are good pairs, as the inclusion of B in D
  is a subcomplex cofibration and the inclusion of X in Z its pushout.
  Their quotient spaces agree. Compare the relative homology sequences
  using the homology isomorphism B → X above. Hence Z is acyclic. It
  retracts onto D by the height retraction on X, so B is still essential.
  The degree-one obstruction at every point off the cone radius extends
  over D by a constant since its map is constant on B. Consequently
  every filling of a small base circle must still contain B, ruling
  out a simply connected neighbourhood of p.
* Rank 992. Use R(K) on a wedge K of two copies of D. Its fundamental
  group is the free product of two nontrivial groups, infinite by
  reduced words, with trivial abelianisation. All points are cut points.


## Ranks 217, 242 and 459

* Rank 217. Take the telophase interval times a circle. The two
  origins still share a convergent sequence. Contraction of the
  interval factor gives the homology of a circle. The rectangle
  argument of rank 454 gives arcs, using any short open arc for
  the height when the two heights agree, and an arc between them
  otherwise.
* Rank 242. Use uncountably many origins instead and multiply by
  the real line. Give each origin a chart consisting of just that
  origin and the positive interval in the usual topology. The
  charts prove weak local compactness, and the rectangle argument
  still gives arcs. The closure of each neighbourhood of an origin
  at a fixed height contains the whole fibre of origins there,
  a closed infinite discrete set. No such closure is compact.
* Rank 459. Take the contractible bouquet of telophase intervals
  of rank 44 times a circle. No neighbourhood at the common point
  in the bouquet is Hausdorff, since it contains a whole telophase
  interval. The circle factor gives Euler characteristic zero.
  This product is k₃. For A testing closed on compact Hausdorff
  subspaces, the fibres over the bouquet are closed. The projection
  to the bouquet of A intersected with the product with any closed
  piece of the circle tests closed on compact Hausdorff subspaces,
  by compactness of the piece. Thus it is closed. For a point outside
  A choose a closed neighbourhood of its height missing the fibre.
  The complement of the corresponding projection times that
  neighbourhood avoids A, proving closedness.

## Rank 356

The [interval with absorbing tails](../../content/spaces/interval-with-absorbing-tails-xq/index.md)
is k₃. Use its notation pₙ and mₙ. The only pairs of distinct
points failing Hausdorff separation are the pairs pₙ,mₙ. Indeed,
away from 0 ordinary short intervals work except at mₙ, where
one adds an arbitrarily short right tail at pₙ. The origin has
arbitrarily small ordinary neighbourhoods cut between whole pairs.


Suppose A tests closed on all compact Hausdorff subspaces. If a
sequence in A converges ordinarily to a point outside A, discard
finitely many terms so that no term is the inseparable partner of
the limit. The terms and the limit form an embedded convergent
sequence. Each term value can be separated from the limit by disjoint
opens, leaving only finitely many other values to discard using T₁
to isolate that term value. This contradicts the test on A. Hence
A is ordinarily closed.

If mₙ is outside A but each right tail of pₙ meets A, choose points
of A between pₙ and mₙ tending ordinarily to pₙ. They converge to
mₙ as well. Together with mₙ alone they again form an embedded
convergent sequence by the same separation argument. This also
contradicts the test. Thus the complement of A absorbs tails and
is open as required. Local injective path connectedness and failure
of local arc connectedness are already proved for this space.

## Ranks 373, 512, 604, 800, 821 and 867

* Rank 373. Attach a closed interval at a point z off the centre
  of the radially modified ball of rank 77. Arcs concatenate at z
  as in the rooted trees. Interior points of the interval are cut
  points. Every neighbourhood of the centre has closure containing
  the ball, so a regular open containing the centre contains all
  ordinary points except possibly z. Thus semi-Hausdorffness fails.
* Rank 512. In the three-point modification for rank 25, a special
  point has no Hausdorff neighbourhood since every neighbourhood
  of it is dense. Ordinary points away from the three points have
  ordinary Hausdorff neighbourhoods. Thus the space is not even
  homogeneous.
* Rank 604. Apply the metric R(K) construction to the figure eight.
  The fundamental group remains free on two generators, and all
  points are cut points with no compact neighbourhood.
* Rank 800. Use the single-point coarsening of rank 39 on the Hawaiian
  earring, at its common point. This T₁ space is Rothberger. Every
  neighbourhood there contains a whole earring circle which cannot
  contract in the space, since all homotopies from metric spaces are
  ordinarily continuous.
* Rank 821. The circle times a nonseparable Hilbert space with the
  single-point coarsening of rank 106 is ω-Rothberger with vanishing
  Euler characteristic. Failure of k-Menger rules out strategic
  k-Rothberger.

* Rank 867. Use the three-point modification of rank 25 on
  three-space minus a sequence of points converging to an ordinary
  point p that remains in the space. Choose the three noncollinear
  special points off this closed sequence with limit. The ω-cover
  argument is unchanged. For a basic neighbourhood of a special
  point h take its ordinary closed deletion set and add the sequence
  with limit and the other two special points. This is closed in
  three-space, since the only missing ordinary points of the original
  space are the deleted sequence. Its radial saturation from h is
  closed, supported on countably many lines through h. Deleting that
  saturation gives a star-shaped refinement, so there is a basis of
  arc connected opens as before. At p every neighbourhood contains
  a small sphere around a missing point, avoiding the other missing
  points. It cannot contract in the whole space, by radial projection
  from that missing point in the ordinary topology. This test is valid
  since every converging sequence converges ordinarily, as in rank 39,
  so homotopies with metric domains are ordinary continuous.

## Ranks 150, 199, 285, 289, 406, 462, 535 and 996

The three-point modification of rank 25 has a basis of contractible
opens. Indeed at a special point choose a star-shaped neighbourhood
omitting the other two special points. The linear contraction toward
its centre is continuous at ordinary source points by ordinary
continuity and at the centre since every smaller basic star stays
inside itself throughout. Elsewhere ordinary balls suffice. This
proves all the indicated positive local homotopy conditions. The
singular chain complex agrees with that of ordinary Hilbert space,
since continuous maps from compact metric simplices are ordinarily
continuous. In particular the homology is finitely generated. Use
the same cover and game arguments as for rank 25.

## Rank 923

Let P be the four-point ordered space with two minimal and two
maximal points, each minimal point below both maximal points.
Use the upper topology. Its fundamental group is infinite cyclic,
by the finite-space comparison with the order complex, which is
a four-cycle. On an uncountable power of P use the basis obtained
by imposing a principal upper set on each of countably many
coordinates and leaving the rest free. This topology is closed
under countable intersections of opens. Indeed at each point of
the intersection impose the principal upper sets of its own
coordinates over the countable union of the supports.

Every basic open is path connected. In each unrestricted coordinate
one can pass between any two values by a chain of comparisons of
the form x ≥ u ≤ v ≥ w ≤ y, taking u and w minimal below the
endpoints and v any maximal value. In a restricted coordinate use
the prescribed minimum for all three intermediate values. The
resulting comparisons hold simultaneously in the power, where
comparable points have a path by jumping immediately from the
lower to the upper value. Finally every basic neighbourhood contains
a whole unrestricted coordinate copy of P that is a retract of
the ambient space. This prevents semilocal contractibility.


## Rank 909

Every well-based R₀ space with open path components is first countable.
Fix x. The closure F of its singleton is the intersection of all its
neighbourhoods by R₀. If F contains the path component of x then F is
itself a neighbourhood, giving a least neighbourhood. Otherwise take
a path from x to a point outside F. The inverse image of F in the
interval is a nonempty proper closed set. At a boundary point take
a sequence from its complement converging to that boundary point.
Its image converges to x because all members of F have the same
neighbourhoods. For each image term choose a member of the well-ordered
decreasing neighbourhood base of x omitting it. These members form
a countable base. Indeed, each neighbourhood contains a basic set,
which must contain some term and thus include the chosen basic set
omitting that term. This proves the implication. Locally arc connected
spaces are T₁ and have open path components, and T₁ first countable
spaces have Gδ points.

## Checks on the search

The local reference index was searched for local arc connectedness,
semi-Hausdorffness and injective paths. The Hausdorff path-to-arc
implications and metric continuum results found there do not decide
these non-Hausdorff examples. The definitions were checked against the
property pages. These arguments do not assert literature priority.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
