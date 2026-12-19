# Homotopy and the ranked triples

These are informal witness arguments, numbered as in the original
list of 1,000 assignments.

## Ranks 54, 133, 154, 169, 176, 249, 291, 546, 580, 615, 655, 708, 860, 893, 921 and 994

Use the space X of [descending circles](../../content/spaces/descending-circles/index.md),
with points p, rᵢ, cᵢ, uᵢ, vᵢ and basic neighbourhoods Nₙ of p
as there. Recall that Nₙ₊₁ contracts in Nₙ. These sets are path
connected by comparisons. Away from p there are contractible least
open neighbourhoods. This gives LC and LC¹, while every neighbourhood
of p has a four-point circle as a retract, so none is simply connected.

* Ranks 291, 546, 580, 615, 893 and 921. The isolated uᵢ,vᵢ are
  dense, so every dense open set contains all of them and X is Baire
  and of second category. The point p is fixed by every homeomorphism,
  since it alone has no least neighbourhood.
* Ranks 154 and 176. Add an uncountable discrete summand. Countable
  dense homogeneity holds vacuously by nonseparability.
* Ranks 54 and 133. Add a least point b with only the whole space as
  its open neighbourhood, keeping X open. The resulting space is
  contractible by jumping to b at the final instant. Thus every
  point has a simply connected neighbourhood, yet inside the open
  subspace X the failure of local simple connectedness at p persists.
  LC and LC¹ hold also at b by contractibility.
* Rank 169. Attach an ordinary circle at b in the previous example,
  with the final topology. The neighbourhoods at b consisting of
  the whole previous space and a short open arc are contractible.
  Each part contracts fixing b. Continuity of the combined homotopy
  follows since product with the closed unit interval preserves
  quotient maps. The circle is a deformation retract, so the
  Euler characteristic vanishes. Again X is open.
* Ranks 249 and 708. Multiply X by an indiscrete space of cardinality
  continuum. Opens are inverse images of opens of X. The projection
  on each such open is a homotopy equivalence by taking a constant
  section in the second coordinate and jumping to that section.
  The same holds on the whole space, and LC persists by first
  collapsing the second coordinate. Every path joining projected
  points lifts to an injective path between any distinct prescribed
  endpoints by taking distinct fresh labels at all interior times.
  This applies globally and in the path connected basic opens.
* Rank 860. Attach a fresh copy of the meagre real tree from rank
  28 of the path notes at each point of X, using the final topology.
  Every nonempty open contains an open piece of a tree. Projection
  to that tree collapsing the rest to the attachment point is
  continuous, so no compact set contains such a piece. For LC at a
  core point, restrict to small convex balls about the origins over
  a suitable open trace and contract them radially before performing
  the local contraction in X. Again product with the closed unit
  interval preserves the defining quotient. Every open neighbourhood
  W of p retracts onto its trace on X. Collapse the parts of attached
  trees in W to their roots if these are present, and to p otherwise.
  This is continuous by the final topology on W, so the trace still
  obstructs simple connectedness.

For 994 we check that X has finitely generated integral homology
in total. Use the open cover N₁ and ↑r₀, whose inclusion maps in X
are both nullhomotopic. Their intersection consists of u₀ and v₀
as isolated summands together with the union of ↑r₁ and ↑c₁.
The latter two contractible opens intersect in the two isolated
summands u₁,v₁ and the contractible ↑c₂. By Mayer–Vietoris the first
intersection therefore has finitely generated homology concentrated
in degrees zero and one. Reduced Mayer–Vietoris for the original
cover embeds each positive homology group of X into the preceding
reduced homology group of that intersection, since the two inclusions
induce zero on reduced homology. This gives the assertion.

For 655 extend X by two points r∞ and c∞. Give each the neighbourhood
basis of the principal upper sets of its respective chain, adding
r∞ to opens containing an rᵢ and c∞ to opens containing a cᵢ.
Precisely, take the opens U of X with r∞ included exactly when U
meets the r-chain and c∞ included exactly when U meets the c-chain.
This is a topology since these are increasing chains. The new points
have bases of contractible sets with least points. The shifts
rₖ ↦ rₖ₋₁ and rₖ ↦ cₖ in the contraction of Nₙ₊₁ in Nₙ extend by
sending r∞ to r∞ and c∞ respectively, always fixing c∞. Continuity
follows from the two tail bases and the pointwise comparisons are
preserved. The retractions from Nₙ onto the four-point circle extend
by sending both new points to uₙ, as both chains already map there
eventually. This also obstructs simple connectedness of arbitrary
neighbourhoods of p, by taking the least n with rₙ present.

The extension is sober, hence well-filtered. In an irreducible closed
set meeting an isolated point that point is generic. Otherwise
the set lies in the chains and p. If it meets a chain unboundedly
it contains its new endpoint. If it contains c∞ then that is generic,
since its closure contains both chains and p. If it contains r∞ but
not c∞, the c-indices present are bounded. Any cᵢ present would give
two opens ↑cᵢ and ↑rⱼ for j above that bound meeting the closed set
with intersection missing it. Thus r∞ is generic, since its closure
contains p and the r-chain. Finally if both chains are bounded, the
closed set is finite and irreducibility gives a generic point. These
generic points are unique by T₀, directly from the neighbourhood bases.

## Ranks 142, 186, 337, 387, 980 and 982

* Rank 142. Use real infinite projective space. Its universal cover
  is the infinite sphere, contractible by Whitehead's theorem
  and vanishing of all homotopy groups. Thus the fundamental group
  has order two and rational reduced homology vanishes by transfer.
  An H-space multiplication is given by tensoring lines and identifying
  the tensor product of the two countable-dimensional real vector
  spaces with one such space by a basis bijection. Use the weak CW
  topology and send the pair of first basis vectors to the first
  basis vector. Continuity holds on products of finite stages and
  hence globally since the product of these two countable CW complexes
  has the CW topology. Both translations at the first line are pointed
  homotopic to the identity. Their linear inclusions induce identity
  on the fundamental group by lifting to the sphere, and the target
  is an Eilenberg–Mac Lane space.
* Rank 337. Multiply the same space by a circle. This remains
  aspherical with torsion in the fundamental group and rational
  homology that of a circle, giving Euler characteristic zero.
* Ranks 980 and 982. Use a countable simplicial model for real
  infinite projective space. For example triangulate the successive
  cross-polytope boundary spheres compatibly, subdividing
  barycentrically before quotienting by the antipodal map. A flag
  of face orbits lifts uniquely once the largest face is chosen,
  since that face contains no antipodal vertex pair. Take the
  nonempty simplices of the quotient complex ordered by inclusion,
  with the upper set topology. By the Alexandrov space comparison
  theorem its homotopy groups and singular homology agree with those
  of the order complex, the barycentric subdivision of the original
  model. Thus it is aspherical with fundamental group and first
  integral homology of order two. It is countable, hence Menger
  and of cardinality below the continuum.
* Rank 186. Take a CW presentation complex with one vertex, countably
  many generators and the commutator relation for every pair. Its
  fundamental group is free abelian of countably infinite rank.
  Local contractibility of CW complexes gives semilocal simple
  connectedness.
* Rank 387. The homogeneous manifold SU(3)/SO(3) is simply connected
  and has second homotopy group of order two by the homotopy sequence
  of the bundle. Indeed SU(3) has zero first and second homotopy
  groups by its transitive action on the five-sphere with stabiliser
  SU(2), a three-sphere. Hurewicz gives zero first homology and
  second integral homology of order two.

## Ranks 145 and 539

Use the presentation complex of Higman's group with generators
a,b,c,d and relations x y x⁻¹ = y² for the cyclically successive
pairs (a,b), (b,c), (c,d), (d,a). The integral cellular boundary
in degree two is a signed permutation matrix and the boundary in
degree one vanishes. Thus the space is acyclic.

To recall the asphericity argument, each one-relation piece is a
mapping torus of the degree-two circle map, with group an ascending
HNN extension of the integers. Both generators have infinite order
and their cyclic subgroups meet trivially by the exponent map to the
stable letter and the base group embedding. This piece is aspherical,
since its infinite cyclic cover is a telescope and any map of a sphere
of dimension greater than one fits inside a finite subtelescope
retracting by deformation to a circle. Glue the first two pieces
along the b-circle and the last two along the d-circle. In each
amalgam the generators a,c generate a free group by the normal form
theorem, since their nonzero powers avoid the amalgamated subgroup.
Thus the final gluing along the bouquet of the a,c circles is again
along an injective subgroup. All these gluings preserve asphericity.
The universal cover is a tree of contractible pieces with contractible
edge spaces by the normal form theorem, so any sphere in it contracts
inside a finite subtree of pieces. The fundamental group is nontrivial
by the subgroup injections and torsion free since each finite-order
element in an amalgam or HNN extension is conjugate into a vertex group.

## Ranks 324, 435, 766 and 967

Use the single-point topology change of rank 39 in the path notes,
on the two-sphere for 324 and on the real projective plane for the
other ranks. At o require countable ordinarily closed complements
of open neighbourhoods, keeping ordinary opens away from o. Maps
from metric spaces into these spaces are exactly the ordinarily
continuous maps by the converging sequence test of rank 39. This
preserves second homotopy for the sphere and the fundamental group
and first integral homology of order two for the projective plane.

These spaces are subparacompact. Given a cover choose a member about
o whose complement K is countable and ordinarily closed. Retain this
member and cover K by refining opens in its ordinary 1/n-neighbourhood,
avoiding o. Every point off K is covered exactly once at some such
stage. For each point of K take a further stage retaining just one
cover member at that point and removing the point from all others,
possible by T₁. This suffices since K is countable.

For 435 and 766 attach to each point x a countable sequence of isolated
points converging to it. Use a basis at x consisting of base opens U
about x together with every attached sequence over U in full, except
for possible finite deletions in the sequence at x. These sets give
the required topology, since at every other root in U one can
restrict to U minus x. Every isolated singleton is clopen. For
distinct roots x and y remove y and its entire sequence. This open
neighbourhood of x has closure missing that sequence, so y is outside
the interior of the closure. This proves semi-Hausdorffness. The
original space is a retract by projection, preserving the required
torsion obstructions.

Every neighbourhood of o still has countable complement, with or
without the extra sequences. A first selection covering o and then
covering remaining points in order gives Rothberger. For ω-covers
include o every turn and also include the first n terms of enumerations
of all the previous countable omissions on turn n. This gives
ω-Rothberger.

## Rank 342

Start with the [two-pole extension of the antipodal sign quotient](../../content/spaces/two-pole-antipodal-sign-triples/index.md).
Use the upper set topology of its order. Above each old point x
add two fresh maximal points whose strict predecessors are exactly
the old points below or equal to x. The original space is a retract
by mapping each new pair to x. Hence its homology torsion persists.
There are still only two minimal elements, and every point lies
above one of them. Choosing a cover member at
each minimum gives a subcover of size at most two. This gives
covering dimension at most one.

All principal upper sets are regular open. For any old point y outside
such a set, at least one of its new successors is outside the set
and, being isolated, outside its closure. Thus y is outside the
interior of the closure. For new points this follows immediately
from isolation.

## Rank 260

Use the real line with a separate ordinary ray at each reciprocal
positive integer in the final topology, as at rank 505 in the
cut-point notes. It is weakly first countable and the union of
the positive parts of the rays has 0 in its closure but no sequence
there converging to 0. Nor can a transfinite sequence there converge
to 0. For countable cofinality take a countable cofinal subsequence.
For uncountable cofinality the line projections would eventually
equal 0 by first countability, which is impossible. Basic
neighbourhoods are contractible by contracting the attached short
initial intervals and then the interval on the line, giving LC¹.

## Ranks 563, 592, 720 and 790

Let B be the four-point circle, with two minima a,b both below
two maxima c,d. Use levels B × ℕ in the product order, adjoin p
above every level, and add mutually incomparable maximal points
qₙ, each above exactly the levels numbered through n. None of them
is comparable to p. Use the Scott topology. The only directed
supremum not attained by its directed set is p, from unbounded
levels. Thus the Scott opens are precisely the upper sets that,
if they contain p, contain all sufficiently late levels. Indeed
the chains for each of the four fixed labels force a full tail.
The topology recovers the order since principal lower sets are
Scott closed.

Write Vₙ for p, the levels from n onwards and the qᵢ for i ≥ n.
These opens form a neighbourhood base at p. Each Vₙ is path
connected by comparisons. Each is simply connected, as follows.
Cover Vₙ by two opens consisting of Vₙ₊₁ together with the principal
upper set of (a,n) or (b,n). Their intersection is path connected.
Each open deforms into Vₙ₊₁ fixing it throughout. For example, in
the first open collapse all the extra points to (a,n). This map
is below the identity and below the map sending the extra level
points one level up with unchanged labels and qₙ to p. The maps
preserve order and are continuous since they fix the tail. Pointwise
comparable continuous maps are homotopic by a single jump, always
using the larger map except at one endpoint of the time interval.
This gives the asserted deformation.

By van Kampen every loop at p in Vₙ is homotopic there to one in
Vₙ₊₁. Iterating over time intervals summing to one and finishing
with the constant loop is continuous since the Vᵢ shrink to p.
This proves simple connectedness. There is a simply connected open
basis also at an arbitrary level point x. Use ↑x together with Vₘ
for large m. As above, collapse the extra points to x, then move
their level points to level m and their extra maxima to p. This
deforms the open onto Vₘ. The points qₙ are isolated.

For each n the subspace consisting of level n, p and qₙ is a
finite model of the two-sphere. It has the upper topology on this
finite suborder, since an arbitrary upper trace can be extended
upward and supplied with a late tail. Its order complex is the
suspension of a circle. It is a retract of the whole space. Send
earlier levels to level n with labels unchanged, all later levels
to p and every qᵢ except qₙ to p. This is continuous by order
preservation and the constant tail. By the finite space comparison
theorem each of these spheres has nonzero second homotopy group.
Every neighbourhood of p contains a whole such retract, so its
inclusion is not nullhomotopic.

The space is countable and hence Rothberger. Any cover has a
two-member subcover by choosing members at (a,0) and (b,0).
Thus the covering dimension is at most one. The simply connected
basis gives LC¹, and the failure of semilocal contractibility
rules out both LC and weak local contractibility.

## Ranks 284, 724 and 861

Use the product of a circle and countably many copies of a connected
CW Eilenberg–Mac Lane space K(ℤ/2,2). Products of open arcs and
contractible basic neighbourhoods in finitely many coordinates,
with full remaining coordinates, give a simply connected open
basis. Here one may take the usual simplicial realisation as CW
model, using open stars after subdivision. No neighbourhood is
contractible since it contains an entire factor as a retract. This
also gives LC¹ and rules out local contractibility.

The product omitting the circle is rationally acyclic. Its only
nonzero homotopy group is in degree two, a product of groups of
order two, hence torsion. The rational Hurewicz theorem applied to
its CW approximation gives vanishing reduced rational homology
in all degrees. Consequently the full product has the rational
homology of a circle and Euler characteristic zero.

## Ranks 530, 676 and 993

Take uncountably many closed unit intervals with a common origin o.
Require open trace on each interval and require neighbourhoods of o
to include every interval in full except finitely many. This compact
Hausdorff space has a contractible open basis. At o take whole
intervals with finitely many shortened to initial segments. Scale
linearly towards o, a continuous contraction since every smaller
basic neighbourhood at o is invariant throughout the deformation.
Compactness implies pseudocompactness and k-Lindelöfness. For
ω-Menger use compactness of each nth power to choose on turn n
finitely many members of the given ω-cover whose nth powers cover
that power.

Number countably many distinct arms by positive n. On these arms
use radius divided by n and elsewhere set the function equal to
zero. This is continuous by the neighbourhood rule at o. Its cozero
set accumulates at o, so any continuous function giving a disjoint
cozero set must vanish at o. Such a function can be nonzero on only
countably many arms, since each positive threshold for the absolute
value is exceeded in only finitely many arms. The union of the two
cozero sets cannot be dense.

## Rank 598

Use separable infinite-dimensional Hilbert space with the topology
change at the origin from rank 39 of the path notes. Neighbourhoods
of the origin have countable ordinarily closed complements. This
gives Rothberger and retains the ordinary singular chain complex,
hence rational acyclicity. Every compact K is ordinarily compact.
Otherwise choose a sequence without an ordinary cluster point in K.
If zero is absent from K this contradicts the unchanged topology
there. If it is present, any ordinary subsequential limit outside
K would be nonzero. The subsequence and its limit form a countable
closed compact set, with the ordinary topology since every relatively
closed subset is also countable and ordinarily closed. Intersecting
with K contradicts compactness in this Hausdorff subspace. Thus
the sequence has no ordinary cluster point anywhere. After discarding
zero its range is closed discrete even in the modified topology,
another contradiction. Since compact sets have empty ordinary
interior, the space is nowhere locally compact.

## Rank 716

Start with the Hawaiian earring. Attach countably many closed
unit intervals at each point of a countable dense subset, then
repeat at countably many dense interior points in each newly added
interval. Use the final topology of all these pieces. Retraction
onto the earring by collapsing the intervals shows that whole
small circles give essential loops in every neighbourhood of their
junction. Compact sets meet only finitely many pieces in points
first introduced there. Otherwise choose representatives from
infinitely many distinct pieces. Every subset of the chosen points
is closed, by testing on each piece where it meets at most the
chosen representative and the attaching endpoint. This contradicts
compactness. Every open set meets infinitely many such pieces by
the dense attachments, so no compact set has interior. The first
n pieces of an enumeration form compact unions cofinal among
compact subsets. Selecting one cover member for each such union
gives k-Menger.

## Rank 961

Use uncountably many closed unit intervals with their origins
identified. Require usual open trace on each arm. At the origin
take initial segments on every arm with lengths bounded below by
a common positive constant apart from countably many arms. This
topology refines the ordinary tree metric topology, so the diagonal
is Gδ. Initial segments contract by radial scaling as above, giving
LC¹. At each reciprocal positive integer height take points in
uncountably many arms, always using fresh arms. The origin is in
the closure of this set. Each countable subset is avoided in a
neighbourhood by shortening its countably many arms independently.
This disproves countable tightness.

## Ranks 232, 495, 519 and 859

Take countably many closed unit intervals with common origin o and
give each arm its usual topology. For a neighbourhood basis at o
take initial open segments on each arm, using [0,1) on all but
finitely many arms. These sets contract by radial scaling and are
arc connected, as is the whole space. The space is Hausdorff since
individual arms can be excepted at o. The outer endpoints form a
closed set. Every neighbourhood of o is dense on all but finitely
many arms, so every such endpoint is in the interior of its closure.
Thus no regular open neighbourhood of o avoids the endpoint set.
This disproves semiregularity and complete regularity.

Cover by the open complement of the endpoints and, for each endpoint,
the positive part of its arm. A locally finite open refinement
would need a separate member for each endpoint, and a neighbourhood
of o meets all but finitely many of these. Thus countable
paracompactness fails.

For a finite open cover take a member covering o and a basic open
inside it as above. Cover the outer endpoint of each nonexceptional
arm by one short positive open interval refining the cover. The
resulting order on these arms is at most two. On each exceptional
arm choose an ordinary open cover refining the given cover, using
the prescribed initial segment at o and open intervals away from
o elsewhere. Pass to a minimal finite subcover there. Its order is
at most two since of three intervals meeting at a point one would
be redundant. Combine the initial segments into one neighbourhood
of o and group all refining sets by their original cover members.
This gives covering dimension at most one.

## Rank 507

Apply the second cone construction of the fixed-point notes to
the ordinary double-limit sequence space of rank 670. Any two
points are joined by an arc, since the topology on any one or
two fibres is the ordinary finite wedge topology. Use the same
subparacompactness argument as at rank 360, noting that a countable
T₁ base has open refinements giving order one at each prescribed
point in turn. The two convergent sequences obtained by choosing
one limit at a time are compact saturated subsets of this T₁
cone, and their intersection is an infinite discrete space.
Coherence fails.

## Rank 807

Use the ordinary quotient cone on [Bing's Example G](../../content/spaces/bing-example-g/index.md),
denoted here by B. This cone contracts to its tip, so has finitely
generated homology. The contraction is continuous since the product
of the defining quotient map with the identity on the unit interval
is quotient. Its closed copy of B prevents collectionwise normality.

The cone is normal. Indeed B is countably paracompact and normal,
so its product with the compact interval is normal by Dowker's
theorem, and collapsing the closed top is a closed quotient map.
Also B has covering dimension zero. Disjoint closed sets can be
separated by a clopen set. Use the coordinate corresponding to
the principal indices on one side to give a separating clopen
cylinder on the principal points, then add or remove the required
isolated points. The changed points lie in two closed sets consisting
only of isolated points, obtained by intersecting each given closed
set with the wrong side of the cylinder. These are clopen, so the
adjustment preserves clopenness.

For a finite open cover of the product, take the countably many
ways of covering the interval by finitely many rational intervals,
each assigned to a member of the given cover. The set of base points
where the closure of each interval fits its assigned set
is open by compactness. These sets cover B by using intervals short
enough that their closures still fit. By countable paracompactness
and normality this countable cover has a closed shrinking. Enlarge
each closed set to a clopen set within its assigned open, then
disjointify in enumeration order. On each clopen part take a
minimal subcover of its interval pattern. This has order at most
two, since of three overlapping intervals one would be redundant.
Grouping the rectangles by assigned member proves dimension at most
one for the product. Apply the countable closed sum theorem in
the normal cone, using the tip and the closed strips bounded away
from it. Thus the cone has finite covering dimension and is weakly
infinite-dimensional.

## Rank 865

Use Bing's Example G again, writing P for the principal points and
D for the isolated points. For every pair p in P and d in D add
a closed unit interval joining them, all interiors disjoint. Require
opens to have open traces on B and on each interval. Additionally,
at each principal point p of the open require that it contain the
entire intervals from p to every d in some B-neighbourhood of p.
These rules define a topology. The space B is a closed subspace
with its original topology, since an arbitrary open trace extends
by all interval interiors. Thus collectionwise normality fails.

To verify complete normality let A and C be separated sets. Their
traces on B are separated there. Use complete normality of B to
take disjoint open neighbourhoods U and V of the respective traces,
also removing from U all points in the closure of C in the whole
space and likewise for V. At each principal point in U require
whole intervals towards all isolated points sufficiently near in U.
These intervals can be taken disjoint from C by openness of the
complement of its closure. Do likewise in V. None of the prescribed
whole intervals conflict since their endpoints are on the same
designated side. On each other interval separate the traces of A
and C by disjoint opens, prescribing endpoint membership according
to U and V. Indeed one can first add the required endpoints to
the respective separated sets, which remain separated by the closure
avoidance above. Remove undesired endpoints from the resulting
opens. These choices glue to the required disjoint neighbourhoods.

At an isolated vertex of B the independent short intervals on its
incident edges give a contractible open basis. At p in P use a
B-neighbourhood containing no other principal point, so small that
the intervals to all isolated vertices in it fit inside the given
open. Include these intervals in full, short initial segments on
every other edge from p, and short terminal segments on all other
edges incident to the included isolated vertices. These are basic
opens at p.

First contract the short terminal segments to their isolated vertices,
then contract the remaining star to p along its radii. Here is a
continuity check at p. Inside any smaller basic open about p, retain
the full edges to its smaller B-neighbourhood. On these edges, and
on the associated terminal segments shortened as needed, both stages
stay inside the smaller open. On the other edges from p an initial
part suffices for the same reason. Thus a whole neighbourhood of p
stays inside the target throughout. Elsewhere the domain is locally
an interval or a star of independently shortened intervals with
the final topology. The contractions on these patches are continuous
on each interval and product with the time interval preserves their
quotient maps. This proves local contractibility, in particular LC¹.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
