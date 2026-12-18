# Combining constructions on 32 coordinates

The [Lean proofs](formalisation/research.md) supply all 51 terms in the
table below. They give **33,857,152 distinct full assignments** (0.78830%)
in ZFC, and **45,227,056** (1.05302%) if $\aleph_1<\mathfrak c$.
The strict inequality is used only for (26) and (26,29). For both terms
the space has uncountably many arms but every discrete set has size at
most $\aleph_1$. This allows weak Lindelöfness to fail without a closed
discrete subset of size $\mathfrak c$.

This note explains the method using the definitions in
[the property catalogue](../../content/properties) and the numbering in
[the list of signed properties](../../content/profile-families/independent-projection.md). Some of the informal examples differ from the
witnesses in the [proof guide](formalisation/research.md), which lists
the precise choices used in Lean. In particular the formal argument
uses two components for the Euler correction.

## How to read the construction

Start with all answers yes except 11, 14, 16, 18 and 24. Record a change
from this vector by writing the index. Thus 16 means the *presence* of a
closed discrete set of size continuum. The following table describes changes
to combine by taking **any union**, including the empty union. Spaces
implementing the different changes need not be homeomorphic when used in
different unions.

| Construction | Possible sets of changes, one per term |
| --- | --- |
| Final choices | 13 · 14 · 28 |
| Polyhedra | 9 · 22 · 25 · (13,30) · (25,30) |
| Dimension | 2 · (2,31) |
| Comb and oscillating curve | 4 · (4,20) |
| Two cones on a shrinking bouquet | (2,20) |
| Mapping tori | (3,22) · (3,9) |
| Meagre tree | 19 |
| Long rays and ordinal cone | (6,7,26) · (3,4,20,21) · (4,8,21,27) |
| Metric stars | 32 · 26 · (16,26) · (15,16,17,26) |
| Weak stars | 12 · (12,16,17,26) |
| Compact stars | 23 · (15,17,23) · (23,27) |
| Missing tips | (1,10,27) · (1,10,16,23,27) |
| Filter stars | (23,29) · (8,29) · (26,29) |
| Weak trees | 8 · (8,19,21) |
| Orders | 5 · (5,7) · (5,27) · (5,7,10) · (5,31) · (5,15) · (5,6,7,10,31) · (1,2,5,6,10,16,27) |
| Bottom extensions | Add **either** 14 **or** 23 to each of (5,17), (4,5,21), (5,12,17), (5,15,17) |

The external command `uv run tools/profile_dag.py families` reads the
[registered inputs](../../content/profile-families/independent-projection.md)
and counts solutions of the implications
$$
 i\in S\quad\Longrightarrow\quad
 \bigvee_{T\ni i}\bigwedge_{j\in T\setminus\{i\}}j\in S
$$
where $T$ runs over the table. These say precisely that the union of all terms
contained in $S$ covers $S$. Coordinates 11, 18 and 24 are held fixed. This
counts sets of answers, with no multiplicity for different recipes.
For each term the counter introduces one Boolean variable equivalent to
all its changes being present. Once the answers are chosen every such
variable is determined.

## Combining the examples

Use finite disjoint sums. For the 28 coordinates other than 13, 24, 28 and
32, the indicated changes combine by union, apart from 11 and 18 which are
settled by a compulsory component below. This follows from the 28 binary
sum equivalences in [ProjectionSums](../../lean/TopologyByExample/Theorems/ProjectionSums.lean). The two disjunctive
properties are 14 and 16. All our summands are connected. Hence 32 is also
conjunctive here. Homeomorphisms permute the finitely many components, and
the subgroup preserving each is open by testing one point per component.
Its topology is the product of the compact-open topologies. Translation by
a fixed homeomorphism on either side and conjugation by one are always
homeomorphisms, so this open subgroup suffices to test the group operations.

Here and below one may attach a finite bouquet of spheres of dimensions at
least two by a **bridge**, a copy of the unit interval with its ends identified
with the selected points in the two spaces. This keeps the original space a
retract. Open sets extending each side just into the bridge give the ordinary
free product and reduced direct sum formulas for fundamental groups and
positive degree homology by van Kampen and Mayer–Vietoris. For the terminal long ray use van Kampen on the path
component containing the attachment. The bridge also
lets a simply connected neighbourhood or a contraction on the original side
be extended over a short collar. For a contraction on a neighbourhood simply
collapse the collar first. In the cases of failure a retraction preserves the
obstruction to a contraction, and the specific essential loops used below
survive the attachment.

Attach an $S^2$ this way to each example, except where the bottom
extension recipe explicitly omits it for change 14. A path
connected space retracting onto $S^2$ cannot be an H-space. Composing the
multiplication with inclusion and retraction gives a multiplication on the
sphere with both restrictions homotopic to the identity, by a path from the
unit to the included basepoint. It must pull the degree-two generator back
to $a+b$ on the product, whose square is $2ab\ne0$. This contradicts the
zero square on the sphere. For 14 one can always include a separate $S^3$
with its usual multiplication. The bottom extensions specify when to omit
their bridge.

For a compulsory component take a compact metric tree consisting of a
spine $[0,1]$ with $n+5$ short terminal edges of length $1/n$ attached at
$1/n$ for each $n\ge2$. Attach $S^2$ by a bridge at 1. This component has
infinitely many orbits by the different numbers of components after removing
a branch point. Each such branch point is fixed, provided the added finite
bouquet does not duplicate its order. Infinitely many orders remain unique.
It defeats 18 since a connected strongly locally homogeneous space has a
single orbit. It also defeats 11. Its other relevant properties are those
of a compact, locally contractible, finite-dimensional metric tree with
the finite bouquet attached. The tree contracts along its arcs.

When the total rational homology is of finite type and bounded, adjust the
Euler characteristic of the sum to zero, or to one for change 13, by adding
$S^2$ or $S^3$ spheres at the bouquet of the compulsory component.
Each adds $+1$ or $-1$ respectively. The only rationally unbounded-in-rank
example below already requests 13. Add sufficiently many pairs $S^4,S^3$
there too, with net change zero, to make its fourth Betti number strictly
larger than that of every other component. Each of those numbers is finite.
Every homeomorphism now preserves this component, giving the required fixed
point. For change 28 double the entire resulting sum. Interchanging the two
copies is fixed-point-free. Doubling preserves the vanishing or nonvanishing
requirement, and a finite union of orbits cannot become possible since the
infinitely many point orders in the distinguished components still differ.

## Checks used throughout

* Metrizable spaces have the two normality properties, shrinking and
  meta-Lindelöfness. They are D-spaces, for example by a $\sigma$-locally
  finite base. More explicitly, process locally finite layers in order.
  From each basic open set in a layer with some as yet uncovered $x$ in it
  whose assigned neighbourhood contains the basic set, choose one such $x$,
  using a well-order within the layer. Every point is eventually covered.
  A neighbourhood used for coverage misses all later selections, and the
  finite initial layers are locally finite. The same conclusion holds for
  a countable closed cover by D-subspaces, processing the closed pieces in
  order on the part still uncovered. First countability gives 8, 12, 21
  and 29 by the usual shrinking-base diagonal and sequence tests. Hausdorff
  spaces have closed retracts. In metric spaces all open sets are cozero
  sets. For 23 it also suffices to have a dense union of disjoint open
  intervals on which positive functions can be chosen independently and
  extended by zero, with the continuity checks specified below. Apply this
  to the intersection of the intervals with the exterior of the given
  cozero set.
* A finite-dimensional separable metric piece is countable-dimensional by
  the dimension decomposition theorem. In the concrete polyhedra this
  also follows by splitting Euclidean coordinates into rational and
  irrational values. We use the metric closed sum theorem for covering
  dimension and the classical infinite dimensionality and failure of
  countable dimensionality of the Hilbert cube.
* At a Hausdorff junction with a finite bridge the usual closed gluing
  arguments apply. For clarity, an open cover can first be dealt with at
  the junction by one member and a smaller neighbourhood with closure in
  it, then on the closed remainders of the two sides. This proves the
  required shrinking and refinement assertions where the sides are
  paracompact, also for subspaces for hereditary normality. For the D
  property start with the junction, then cover the closed remainder. For
  finite covering dimension one may add one member for the junction to
  bounded-order refinements on the two open sides in the examples below,
  or extend refinements on each closed side over a short collar by the
  constant retraction. Countable dimensionality follows piecewise.
  Convergent sets at the junction split into their two traces, so an
  infinite trace on one side for infinitely many sets suffices for 12.
  Closure, compact tests and local bases work side by side. For 23,
  complements on both sides may be multiplied by functions vanishing just
  at the attachment point when that point is a zero set and nonisolated.
  We attach on an ordinary interval or metric patch whenever available.
  For a star with no such patch at the root we can use a non-root point
  of an arm. Nonregular junctions are treated separately below.
* For 32 we use the checked [locally compact locally connected Hausdorff
  case](../../content/theorems/locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md)
  and [compact Hausdorff case](../../content/theorems/compact-t2-implies-compact-open-homeo-group.md).
  In other Hausdorff examples the restriction arguments below work also
  with a finite bouquet on a bridge. One convenient convention is to put
  a finite star with a distinctive large finite number of branches midway
  along the bridge, and a different such star at its original end. Choose
  these orders unused elsewhere. These cut points and the intervening arc
  are then invariant. If needed, distinguish the side leading to the
  bouquet by its spheres. Extra finite terminal branches can be permuted
  among themselves. In the tree examples below use only even branch orders
  at least six for markings in the original tree and unused odd orders
  for the two junctions. A finite closed invariant decomposition gives
  the subspace topology from the product of the restriction groups, by
  cutting compact tests into finitely many compact tests. This also works
  for finitely many interchangeable pieces by passing to their open
  stabiliser. For the non-Hausdorff examples we describe the group directly.

## Metric examples and the long ray

**Polyhedra.** Use a finite connected presentation complex of a nontrivial
perfect group, say $A_5$, for 9. It has zero first homology and free second
homology as a two-dimensional complex. Use a circle for 22 and a Moore
space formed by attaching a 3-cell to $S^2$ by degree two for 25. For the
two changes involving 30, attach one sphere $S^2$, respectively one copy
of that Moore space, at each positive integer on a ray. These locally
finite polyhedra have the indicated direct sums in degree two by cellular
chains. The Moore summands contribute no rational homology in positive
degrees. All are locally contractible, Baire, separable and finite-dimensional.

**Dimension and 4.** Use cubes $[0,1]^n$ attached at the integers on a
ray for 2 alone, and the Hilbert cube for (2,31). These are contractible,
locally contractible and locally compact. For 4 take the closed comb
with vertical teeth at $0,1,1/2,\ldots$ and horizontal base joining
their feet. It contracts downwards and then along the base, but has no
connected open neighbourhood small enough around the middle of the
limit tooth.

**Failure of 20.** For (4,20) take the closed sine curve
$y=\sin(1/x)$, $0<x\le1$, including the vertical limit segment,
and join its far end to an end of the segment by an otherwise disjoint
polygonal arc outside the curve. A path cannot pass directly from the
vertical segment onto the oscillating tail. Otherwise the intermediate
value theorem forces both extreme heights arbitrarily close to the time
of passage. More generally a path cannot run arbitrarily far out along
the tail, by compactness of its time interval and the same oscillation
argument. A continuous map from a sphere therefore has image in a finite
initial arc including the vertical segment. Indeed if images escape down
the tail, pass to a convergent subsequence in the domain and join its
terms successively by paths of diameters tending to zero to obtain a
single path. This proves weak contractibility, hence trivial reduced
singular homology by Hurewicz. A neighbourhood at an interior point of
the vertical segment contains points arbitrarily far along the tail.
A homotopy contracting it would give paths from those points to a fixed
point traversing arbitrarily many full oscillations. On the compact set
of a converging sequence of these points together with its limit, the
homotopy is uniformly continuous in time, which bounds that number.
Small connected open neighbourhoods also fail there.

**Two cones for (2,20).** Choose a pole in each sphere $S^{n+2}$,
$n\geq 0$. In their product take the compact subspace $E$ of points
with at most one non-pole coordinate. In the cone $C$ over $E$, write
the radius as 0 at the apex and 1 on the base. Mark the all-poles point
of the base. Identify the marked points of two copies of $C$ to form
$W$. The witness is $W\times S^2$. The two-sphere rules out an H-space
multiplication. The space $W$ is compact metrizable, locally path
connected and countable-dimensional.

Every neighbourhood of the common point contains all sufficiently late
base spheres on each side. Suppose a homotopy contracts this neighbourhood
in $W$. Project to either cone by collapsing the other to the common point.
The track of the common point in this projection must reach the apex.
Otherwise compactness of the time interval gives a single neighbourhood
whose whole homotopy avoids the apex in that projection. Restrict to a
late sphere and project back to its spherical coordinate. This would
contract the identity of the sphere.

Now take the first visit to either apex. At this time a neighbourhood
of the common point already maps entirely into that side away from the
common point, so the opposite projection is constant there. Applying
the same argument to the initial segment of the homotopy forces a visit
to the opposite apex strictly earlier. Thus 20 fails even before taking
the product.

In contrast every map from a compact Hausdorff $K$ with $[0,1]\times K$
finite-dimensional into $W$ is nullhomotopic. In each cone separately
contract the projected map relative to the inverse image of the marked
point. Choose a closed neighbourhood of that fibre on which the radius
is positive and the finitely many low spherical coordinates stay near
their poles. Taper the radius to zero outside this neighbourhood while
keeping it unchanged on the fibre. On the neighbourhood contract the
low coordinates by normalising linear interpolation. For spheres of
dimension at least $\dim([0,1]\times K)$ the dimension bound lets us
move the linear interpolation off zero relative to its unit-length
locus, then normalise. This keeps the endpoints and every coordinate
that started at its pole fixed. At each time the resulting directions
therefore still lie in $E$. The radius vanishes along the frontier,
so the homotopy pastes with the apex outside. Finally slide back to
the marked point along the all-poles radius. The two relative homotopies
fit together in $W$ because at each point at least one projection
stays at the mark.

Taking $K$ to be a sphere gives weak contractibility. If $W$ were
finite-dimensional the argument would apply to its own identity,
contradicting the obstruction above. Hence 2 fails as well.

**The two changes involving 3.** Let $E$ be a shrinking bouquet of
circles, with common point $b$. Take the quotient of $E\times[0,1]$
by identifying the entire top to $(b,0)$. Think of a book of disks
with common radius $b\times[0,1]$ whose endpoints are identified. The
radius becomes a circle $L$. Use this space for (3,22). For (3,9) glue
$L$ to an embedded circle representing a nonidentity element in a finite
two-dimensional presentation complex for $A_5$. Such a circle is obtained
by taking a generator edge of the one-vertex presentation.

The book deformation retracts up to homotopy onto $L$. To see this,
before identifying the two points the cone contracts to its vertex.
More explicitly the mapping torus of the constant map has a semiflow
advancing the height, resetting the horizontal coordinate to $b$ at
each crossing of the top. This descends continuously from the cylinder
by pasting on the two sides of the crossing. After one unit of time its
image is $L$, with restriction the identity after a full revolution.
For the attachment one can use the cofibration of the circle in the
finite complex. Pushing the homotopy equivalence $L\to\text{book}$
out along that cofibration gives a homotopy equivalence from the complex
to the union. In particular $L$ remains essential in both examples.

Every neighbourhood of the identified point contains an entire bottom
circle. A filling of that loop must meet every interior point of its
disk off the common radius. On the punctured disk use the angular map about the
deleted point. Its restriction to the common radius lifts to a
real angle, since the radius before identification is an interval.
Extend the negative of that angle over the disk by Tietze extension.
The corrected map is constant on the whole radius and has degree one
on the boundary. Extend by the same constant on every other page
and on the attached complex. This is continuous by closed pasting,
since the union of the other pages is closed. For a filling in a neighbourhood, its compact image is closed in the
ambient Hausdorff space, so contains the whole closed disk and in
particular $L$. A simply connected neighbourhood would now contract
$L$, a contradiction.

The spaces are compact metrizable. The book has path connected open
neighbourhoods at the identified point made from a top collar and a
bottom collar over a small path connected neighbourhood in $E$. These
contract in the whole space, first shrinking the top collar to the
vertex and the bottom collar to height zero, then advancing the entire
bottom to the top. In the first step the identified point stays fixed.
At other points use short product boxes, which also contract in the
whole space by advancing to the top. In the version with an attached
complex use small polyhedral neighbourhoods along a short arc of $L$
which retract onto that arc, before the same contractions. This proves
4 and 20. The common circle, the countably many open page interiors
and the finite complex give a countable closed cover by pieces of
dimension at most two, using compact exhaustions of the interiors.
This gives 2 and 31.

**A meagre tree.** Start with an interval. Successively attach finite
bunches of intervals at fresh internal points, scheduling a countable
dense set on every edge, so that every branch point has a different
even finite order at least six. Use the path metric on the union,
without completing it. Its countably many compact edges are nowhere
dense, and the dense branch points are fixed individually. This gives
19 and a trivial homeomorphism group. Metric trees contract radially
and have convex balls. The closed sum theorem gives dimension one.
The same construction with total added length summable, followed by
completion, gives a rigid compact metric tree $D$ rooted at an original
endpoint. Indeed finite subtrees approximate it uniformly. A new point
in the completion is an endpoint since every nontrivial direction
contains points of the original dense subtree and paths between those
points were already present. The completed tree has dimension one,
for example project to a sufficiently close finite subtree along
branches and pull back small order-two covers. It has 31 by the metric
dimension theorem.

**The long ray.** Use the [closed-at-zero long ray](../../content/spaces/long-ray/index.md)
without its terminal ordinal. It is countably compact and noncompact.
A closed discrete kernel is finite, so the D property would give
compactness. A point-countable cover of a countably compact space has
a finite subcover. Indeed, without a finite subcover one can recursively
choose points outside the first finitely many members of the countable
lists through earlier points, dovetailing to avoid each listed set
eventually. No point can accumulate the resulting sequence. The cover
by bounded initial segments witnesses failure of 26. The ray has
shrinking and both normality properties by its order, and is locally
Euclidean except at the endpoint. Maps from compacta land in bounded
intervals, giving weak contractibility. Its weight and size are at most
the continuum. Its ordinal points form a zero-dimensional set and the
rest is a sum of intervals. For 2, every finite open cover has a member
containing a tail, since finitely many closed unbounded subsets have
unbounded intersection. Use a bounded compact initial interval for
the rest. Continuous real functions are eventually constant, so
complementing a cozero set reduces to a bounded interval and a constant
tail. With a finite bouquet attached at zero the same arguments apply,
or use the checked [shrinking theorem for ordered spaces](../../content/theorems/go-space-implies-shrinking.md)
on the long part, choosing a short closed collar at zero first.

## Stars and combs

In the following stars join rooted arms by identifying just their roots
to $o$. They have the sum topology off $o$. The interval arms have length
one. Where specified use the rigid compact tree $D$ above, rescaled to
diameter one. A tip in these arms means one chosen endpoint at a fixed
positive distance from the root, the same in every copy. A trace on an arm is always relatively open. The choices
at $o$ are described below.

Here are useful common checks. All the star neighbourhoods have a base
of subtrees, and moving along arcs towards the root contracts the space.
Continuity at the root follows from this same base. The arms away from
the root give a dense open sum of locally compact metric spaces, hence
the stars are Baire. They have countable local $\pi$-bases at the root
by looking just inside one fixed arm. A single extra point and an open
sum of one-dimensional metric spaces give 31 and a uniform bound for
2. For the latter choose one original open set at the point and refine
on the open complement of the point, merging sets with the same label.
The weight is bounded by the number of arms times $\aleph_0$ plus the
size of the displayed root base.

Except for the missing-tip topology one can shrink a root neighbourhood
inside itself with closure by taking smaller radii. On the punctured
space use metric refinements outside a smaller closed neighbourhood,
cutting them off near the root. This proves paracompactness also for
each subspace. More precisely, choose open $V,W$ about the root with
$\overline V\subset W\subset\overline W\subset U$ for a cover member
$U$. On the punctured subspace refine the cover augmented by $W$ locally
finitely, discard pieces assigned to $W$, remove $\overline V$ from
the others and add $U$. This gives 1, 6, 10, 27. For 7 first select the
root and then a kernel on the closed metric remainder. A closed discrete
set omitting the root misses some root neighbourhood, and one containing
it has the same property after deleting the root. Conversely a family of
tips missed by one root neighbourhood is closed discrete. This tests 16
and, by looking at an open cover consisting of a root neighbourhood and
the punctured arms, tests 26 whenever uncountably many open terminal
segments can be missed. If each root neighbourhood contains all but
countably many arms, the space is Lindelöf.

For 32 in stars of copies of $D$ the root is the unique point of infinite
order. A homeomorphism permutes the arms with no internal freedom.
The same assertion holds in the presence of a bridge at the root, with
the tagged branch distinguished by its spheres. The topology on the
permitted permutations is pointwise convergence whenever the following
test holds. For a compact $K$ and open $U$ containing it, fixing finitely
many arms ensures $hK\subset U$. If $o\notin K$, only finitely many arms
meet $K$. If $o\in K$ and $U$ contains a uniform ball, $K$ outside that
ball meets only finitely many arms, and the permutations preserve radii.
Conversely the image of a single point off the root detects the target
arm. This proves the test for the uniform cases. The same proof works
with a bridge by applying the restriction test on the original closed
star and on the tagged side. When 23 is wanted, attach instead at a
non-root point if the root is not a zero set. A marked attachment point
in an arm is fixed, and the arm is preserved, so the argument still works.

**Metric stars.** Use a uniform radius in all arms. For 26 use $\aleph_1$
copies of $D$, for (16,26) use $\mathfrak c$ and for (15,16,17,26) use
$2^{\mathfrak c}$. Disjoint open arms give the weight lower bound.
These are metric trees of dimension one. For arbitrary many arms, split
off the root and use the closed sets at distance at least $1/n$ from it
in the metric closed sum theorem. For 32 alone use countably many
ordinary interval arms. In arm $n$ compress $1/2$ to $1/(n+2)$ by an
increasing piecewise linear homeomorphism, fixing the other arms.
These maps tend to the identity uniformly on compacta, since a compact
set reaches a fixed positive distance in only finitely many arms. Their
inverses fail the compact-open test on the convergent sequence of the
compressed points and the root. The maps extend by the identity over
the tag.

**Weak stars.** Take interval arms and allow arbitrary positive radii
independently. Compact sets meet only finitely many arms off the root,
since a choice of one non-root point per arm is closed discrete. This is
the final topology from the compact arms, proving 29. Closure at the
root is witnessed in one arm, giving 8. A sequence tending to zero in
each of countably many separate arms defeats 12. Indeed a candidate
meeting infinitely many of these sequences would have an infinite
closed discrete selection off the root, contradicting convergence. Every open set is
cozero by independent continuous functions on the arms, with common
value zero or one at the root as appropriate. For 32 the topology is
that of pointwise arm permutations together with the product of the
interval homeomorphism groups. Indeed every compact test sees only
finitely many arms, and restrictions on a chosen arm can be tested
after fixing that arm. Use countably many arms for 12 and $\mathfrak c$
for (12,16,17,26). In the latter case even $\mathfrak c$ root
neighbourhoods do not form a base. Assign each a distinct arm and
shorten it there.

**Compact stars.** Use interval arms, with all but finitely many included
whole. The result is compact Hausdorff. At the root a set accumulating
from infinitely many arms supplies a sequence in distinct arms. For 12,
a sequence hitting some arm infinitely often can use a subsequence in
it. For a countable family of sequences their combined support uses
only countably many arms, where the compact star is metrizable. This
also proves 29 by sequences. A continuous function zero at the root
is supported on at most countably many arms, by the tests at $1/n$.
A cozero set consisting of one punctured arm therefore has no cozero
complement dense together with it. This obstruction survives attaching
a tag at a point of another arm. Take $\aleph_1$ arms for 23, and
$2^{\mathfrak c}$ for (15,17,23).

For (23,27) take the product of the first compact star with $[0,1]$.
It is compact, locally path connected and contractible. The countable
support argument for sequences still applies. Closure at a point over
the root is witnessed by a sequence, either in finitely many arms or by
choosing fresh arms with interval coordinate converging to the desired
value. Hence 8, 12 and 29 hold. For 21 use one arm. Finite rectangle
subcovers pulled back from a finite star times the interval suffice
for 2, since at the root a basic neighbourhood can include all but
finitely many arms whole. For 31 use the root interval and the open
sum of punctured rectangles. A continuous function vanishing on the
root interval is uniformly small outside finitely many arms for any
given tolerance by compactness of the interval. This gives the same
failure of 23. In the subspace of tips and root times a convergent
sequence with the corner (root, limit) deleted, the tip points at
the limit and the root points off the limit are disjoint closed sets.
Any neighbourhood of the latter contains all but countably many tips
at every nonlimit level simultaneously, so separation is impossible.

**Missing tips.** Modify a compact star by allowing a neighbourhood
of the root to omit *every* tip while still requiring the punctured
interval up to but excluding the tip in all but finitely many arms.
The tips are closed discrete and cannot be separated from the root,
giving failures of 1, 10, 27. Use countably many arms for (1,10,27)
and $\mathfrak c$ arms for (1,10,16,23,27). The root together with
the metric remainder still gives 2, 6 and 7, using one neighbourhood
and a refinement or kernel on the remainder. For 26, one member at
the root and countably many more suffice for a dense union. The
sequence proofs for compact stars apply after discarding the tips,
as no subset of tips accumulates at the root. This gives 8, 12, 29.
Continuous real functions are exactly those for the compact star,
by continuity up to each tip. Density of open unions in the original
topology is unchanged, since each basic open patch contains an ordinary
open patch. This proves the claimed values of 23. For 32 a compact
set meets only finitely many tips. Given a root neighbourhood, fix
those arms and the finitely many exceptional arms. All remaining
conditions are automatic. Together with compact tests on single arms
this gives the same group topology as for the weak star. A bridge
can be put on a single arm, with its attachment distinguished by the
branch order. The nonnormality witness can use the other arms.

**Filter stars.** Use a uniform positive ball in every root neighbourhood
and require in addition that the arms outside an exceptional set be
included whole. The exceptional sets form an ideal $I$. In the first
two cases use $D$ as arm.

* For (23,29) take $\aleph_1$ arms and allow countable exceptions.
* For (8,29) take countably many arms and use the ideal complementary
  to a free ultrafilter.

In either case an infinite selection of arms has an infinite exceptional
subselection. Thus a sequence converging to the root must have distances
tending to zero. The countable union of convergent sequences only needs
the ordinary metric diagonal for 12. For 29 the set of all tips is
nonclosed but meets every compactum in finitely many points, since any
infinite trace would contain an infinite closed discrete subset. For 8
in the first case, if the set in question stays away from the root in
the metric, accumulation requires uncountably many arms. A sequence
of type $\omega_1$ on distinct such arms converges. In the second case
the tips admit no converging well-ordered sequence. Countable cofinality
would give an ordinary one and uncountable cofinality would make some
arm occur cofinally. In the first case the cozero support argument from
the compact star applies with countable exceptions. In the second case
the countably many punctured arms admit cozero functions with amplitudes
tending to zero across the list, vanishing at the root. This gives 23
by using the exterior on each arm. The number of basic neighbourhoods
is at most $\mathfrak c$.

**Coherent neighbourhoods for (26,29).** A tempting topology on a
star requires a uniform ball at the centre and the whole spine of all
but countably many arms, allowing arbitrary open thickenings of those
spines. This can destroy radiality. Take identical arms and in each arm
a sequence of points off the spine approaching the same interior spine
point, all outside a fixed ball. Their union accumulates at the centre.
A countable cofinal subsequence would use only countably many arms,
which can all be omitted outside the ball. At uncountable cofinality
a positive distance to the spine cannot tend to zero, since the bounds
$1/n$ would eventually hold simultaneously. The following construction
limits how thin the thickenings can be.

Index the arms by $i<\omega_1$. Take copies of the compact rigid square
with its trees attached at points of positive first coordinate. Mark
distinct points $(0,b_i)$ on the left edges and identify the marks to
form the centre. For each point in arm $i$ write $(x,y)$ for its image
under the retraction to the square, $h=x$ for its height and
$r=\max(x,|y-b_i|)$ for its radius. Each left edge is a spine, and
only the marked point has radius zero. Attach a two-sphere at the centre.

Use finite-to-one functions $e_b:b\to\mathbb N$ for $b<\omega_1$
agreeing modulo finite sets on common domains. To construct them,
number the predecessors of each $b$ injectively by natural numbers.
For $i<b$ go from $b$ to the least-numbered $j$ in $[i,b)$ and iterate
until reaching $i$. Let $e_b(i)$ be the largest number used. This is
finite-to-one by induction, since a bound on the numbers leaves only
finitely many first steps. For $c<b$ and $i<c$, the number of the first
step is at most the number of $c$ in the enumeration at $b$. Discard
the finitely many possible first steps from the domain and the finitely
many $i$ for which $e_c(i)$ is at most this bound. Inductive agreement
between $e_c$ and the finitely many possible $e_j$ gives agreement with
$e_b$ except on a further finite set.

Use the original topology on each punctured arm. A basic neighbourhood
of the centre in the star has parameters $d>0$, $b<\omega_1$ and a finite
set $F$ of indices. Its trace on arm $i$ is given by

$$
r<d \quad\text{or}\quad
\bigl(h<d,\ i\notin F,\ \text{and either }i\ge b
              \text{ or }e_b(i)h d>1\bigr).
$$

To refine two such neighbourhoods take the larger ordinal and smaller
radius, adding the finite set of disagreements to the exceptions. This
also gives a countable neighbourhood base on any countable collection of
arms by choosing a single ordinal above them. In particular countable
traces suffice for the $\alpha_1$ property, hence for 12.

To check radiality at the centre, let $A$ accumulate there. If it
meets uncountably many spines, take points on successively later
spines along $\omega_1$. Otherwise consider the arms where $A$ has
points of height strictly between zero and $d$. If for some $d$ there
are only countably many, restrict to the basic neighbourhood with this
$d$ and use the countable trace argument. In the remaining case, for
each $n$ we can find infinitely many arms with points of $A$ in a band
$\epsilon_n<h<1/(n+1)$ for some $\epsilon_n>0$. Choose countably many
such arms for each $n$ and an ordinal $c$ above them all. Choose one
point for each $n$ on a fresh arm $i_n$ with
$e_c(i_n)\epsilon_n>n+1$. The heights tend to zero. For any fixed $b$,
whenever $i_n<b$ the ranks $e_b(i_n)$ and $e_c(i_n)$ eventually agree.
This gives convergence in every basic neighbourhood.

One point on each spine at radius at least $1/2$ gives a set accumulating
at the centre but meeting every compact subset in a finite set. Indeed
any countably infinite selection uses boundedly many indices and can be
avoided by a neighbourhood at the centre. It is then closed discrete.
This proves failure of 29. Taking a neighbourhood of small height
together with the punctured arms gives an open cover with no countable
subfamily having dense union, so 26 fails. The exception sets are finite,
so the displayed base has size at most $\mathfrak c$. Every discrete
subset is countable on each arm and on the sphere. This is where
$\aleph_1<\mathfrak c$ keeps 16 false.

For the contraction first expand in the square from the marked point,
using $\min(t,x)$ for the first coordinate and linear interpolation for
the second. Then grow the attached trees. At every time the radius
is bounded by its original value. Whenever the height differs from its
original value, the radius is at most the original height. This keeps
each basic neighbourhood invariant. For 23 let $V$ be the complement
of the closure of the given cozero set. On each arm choose a continuous
function $f$ with cozero set the trace of $V$. Use $\min(h,|f|)$.
Positive height is dense, and these functions paste continuously at zero.
Their cozero set is dense in the star's trace of $V$. Combine it with
the part of $V$ on the sphere away from the attachment point. For 32 the
centre is the only point of the star without a compact neighbourhood.
The punctured arms are connected. A homeomorphism identifying arms
would give a homeomorphism of their rigid squares preserving the marks.
The distinct marks prohibit permutations, so the star itself is rigid.
The sphere attachment is treated as in the other tagged stars.

**Weak trees.** Start with one closed interval. Attach closed intervals
one at a time, always at an existing point, using the final topology from
all the individual closed intervals. First take just one interval attached
at each $1/n$, $n\ge2$, on the original interval. For the other version
repeat the dense branching construction of the meagre tree, using this
final topology instead of the metric. Make $1/n$ among the branch points
on the original interval, and keep zero an endpoint.

In either tree a set picking one point in the new part of each of any
collection of these intervals is closed discrete. Each interval sees
only finitely many picks, since it has just one attachment to the earlier
tree. Consequently compacta lie in finite subtrees and 29 holds by the
final topology. A sequence converging to a point eventually runs in
the finitely many intervals passing through that point. Indeed it is
contained in a finite subtree and can there avoid the other closed
intervals. This gives 12 by a metric diagonal. The union of the
punctured branches at $1/n$ accumulates at zero but cannot approach
zero by a well-ordered sequence. Projection to the original interval
would force eventual horizontal coordinate zero in uncountable
cofinality, and countable cofinality would give a convergent ordinary
sequence. This proves failure of 8.

The simple tree has a dense open sum of free interval interiors together
with the free spine segments. This gives Baire and countable local
$\pi$-bases, even at zero. It has 32 because the spine is invariant
(the branch points converge to zero and the arcs between them determine
the spine up to a possible exchange of the two terminal edges at the
last branch point). Compact tests see only finitely many pieces. The
branch points are ordered along the spine, hence fixed after the possible
finite exchange, so the group topology is the product restriction from
the compact spine and individual arms. In the recursively branched
tree the dense points of distinct orders give rigidity. Each closed
interval is nowhere dense, giving 19. Every nonempty open set meets
infinitely many fresh interval interiors. From any proposed countable
local $\pi$-base at zero choose a point from each member in the new
part of a different interval. Their closed set misses zero, contradicting
the definition. This gives 21.

For both trees every open set is cozero. Construct a function into
$[0,1]$ successively on intervals, positive precisely on the required
open trace, matching the already prescribed value at the attaching
endpoint. An interval distance function with rescaling or an extra
zero at the endpoint as appropriate does this. This also proves complete
regularity (use the complement of a closed set, then rescale at a point).
The countable network inherited from countably many intervals gives
hereditary Lindelöfness, hence hereditary paracompactness. The countable
closed cover gives the D property. The weight bound follows by counting
the open traces. For 2, refine a finite cover by constructing a partition
of unity with at most two positive labels at a point. On a new interval
begin with the prescribed vector at its attaching endpoint. Within a
short segment where all its positive labels are available interpolate
to one of them, then use finitely many labelled subintervals with short
overlaps to reach the other end. This construction is continuous on each
interval. The positive loci give the desired refinement. The intervals
also give 31. Open sets admit arc-connected open neighbourhoods by
extending short open segments successively along each new interval
at the included points. Contraction along the tree paths to the initial
endpoint is continuous, for on each interval times the time interval it
uses only a finite subtree, and taking a product with the locally compact
time interval preserves quotient maps. Thus 3, 4 and 20 hold.

## Two further ordinal examples

For (3,4,20,21) use the **long ray with its terminal point included**.
Attach the bridge at zero. At the terminal point there is no countable
local $\pi$-base by uncountable cofinality. Its path component is a
singleton since a separable path image cannot be cofinal below the end.
This gives all three local failures. The terminal point admits ordinal
convergence from any cofinal set. No countably infinite subset converges
there. Elsewhere use first countability. The order arguments above,
compactness and the same eventually constant test give the other
positive properties. For finite dimension one member of any cover
contains a tail. The singleton component adds just one to the rank of
degree-zero homology. The space is **connected** in spite of having
two path components. The sphere obstruction to 14 still works. If the
unit were the terminal point, by compactness of the attached sphere
the two restricted translations, projected to that sphere, would be
uniformly close to the corresponding projected unit translations for
a translating point sufficiently near the end. Short geodesics give
homotopies to those maps, which in turn are homotopic to the identity
by the unit homotopies. Choose this point in the main path component
and move it
along a path to the sphere, giving the same cup-square contradiction.

For (4,8,21,27) take the compact cone on $[0,\omega_1]$, collapsing
the top of its product with $[0,1]$. At an intermediate height over
$\omega_1$, 4 and 21 fail by the local product description. Approach
this point by the set of lower ordinals at heights strictly above the
given height. A countably cofinal sequence would be bounded in ordinal
coordinate after taking a cofinal subsequence, and uncountable cofinality
would force the height eventually constant at its limit. Hence 8
fails. The deleted-corner argument for 27 works using a convergent
sequence of heights. More explicitly delete $(\omega_1,t)$ from the
product with the sequence and separate the row $[0,\omega_1)\times\{t\}$
from the other points over $\omega_1$. Neighbourhoods of the latter
contain a common final segment at every other level.

Every countable set lies in a metrizable subcone, by bounding all its
countable ordinals and including the last point separately. This gives
12. The cone contracts, has weight at most $\mathfrak c$ and has 31
by splitting the heights apart from the vertex into rational and
irrational heights. For finite dimension pull any finite cover back
to the product, use a uniform top strip in one member and finitely
many clopen ordinal pieces with order-two interval refinements
elsewhere. For 23 a continuous function on the cone, viewed as a map
of the ordinal into the metric space of continuous height functions,
is constant on a final segment. It factors through a metrizable cone by
collapsing a clopen tail. That projection is open, so a dense cozero
complementation downstairs pulls back to one upstairs. Attach at a
regular interval point over an isolated ordinal.

## Non-Hausdorff examples

**Orders.** Use the upper-set topology of a poset, allowing a point
to be replaced by an indiscrete class. This means taking the inverse
images of the opens under the quotient map. All the orders below have
a greatest element. Make its class of size $\mathfrak c$, unless a
larger size is specified. Attach the bridge to a member of this class.
Thus the original order part has empty interior in the resulting space
and every neighbourhood of any of its points contains an initial piece
of the bridge. The following choices implement the terms in the table.

| Term | Order, read from bottom to top |
| --- | --- |
| 5 | one singleton below the greatest class |
| (5,7) | the greatest class alone |
| (5,27) | a singleton, two incomparable singletons above it, then the greatest class |
| (5,7,10) | reverse order on $\omega$ |
| (5,31) | $\omega_1+1$ |
| (5,15) | as for 5 with greatest class of size $2^{\mathfrak c}$ |
| (5,6,7,10,31) | reverse order on $\omega_1$ |
| (1,2,5,6,10,16,27) | $\mathfrak c$ incomparable minimal singletons below the greatest class |

The order part contracts to a chosen greatest point by jumping immediately
there. Each principal upper set with a short collar is injectively path
connected. To join two distinct order points put all intermediate
parameters injectively into the greatest class, avoiding the endpoints.
To reach a collar point use a segment of this path and then the collar.
Thus there are bases as required for 4. The bridge and bouquet give
first countability everywhere, and their part outside the order is
dense open and Baire. This proves 8, 12, 19, 21, 29. The order part
is non-$T_1$, hence 5 fails by constant retractions. Its weight is
at most $\mathfrak c$ even for a large indistinguishable class.
For 31 each level is zero-dimensional, whereas a zero-dimensional
subset of a chain cannot include two strictly ordered levels. In the
last example the entire antichain is discrete. Real functions are
constant on the order part. Collapsing it to the attachment point gives
an open map to the metric tag, proving 23. Indeed any open set meeting
the order contains the greatest class and an initial bridge segment.

Here are details of the cover and group checks.

* A closed discrete set meets the order only in minimal singletons.
  Each nonminimal point has a strictly lower point in its closure,
  preventing discreteness of a closed set containing it. No member
  of a nonsingleton indistinguishable class can belong to such a set.
  The minimal singletons in the last example form a closed discrete
  set. If there is a least singleton choose it first for 7. In the
  antichain example choose all minima. Their assigned sets cover
  the order and a short collar, and the compact remaining tag is
  easy to cover by finitely many more points. If there are no closed
  points in the order, assign all other points neighbourhoods missing
  the order to defeat 7.
* Where there is a least element, one member covers the order. In a
  reversed chain any finite cover has such a member by nesting.
  This gives 2 by using the remaining metric part as before. In
  the large antichain partition the minima into arbitrarily many
  nonempty classes and give each its own upper open set with collar.
  Every refinement subordinate to these labels covering the minima
  uses all labels at the top, defeating 2. The principal cover
  similarly defeats 6 for the large antichain and the reverse
  uncountable chain. A point-countable refinement covering the
  order could use only countably many sets through the greatest
  point. In all other cases countably many members suffice. In
  every case the dense separable tag gives 26.
* In the two reversed chains the principal cover cannot shrink,
  since the closure of any open set hitting the order contains
  it all. With a least point, shrink inside one member covering
  the order and an initial bridge segment, then shrink on the
  compact tag beyond a shorter segment. In the large antichain
  even normality fails. In any other case nonempty closed traces
  on the order intersect, so a discrete closed family has at most
  one member meeting it. The same holds in all subspaces for
  chains. To separate such a family, observe that the closed
  union of the remaining members misses the order, hence misses
  an initial collar if there is an order point in the subspace.
  Collapse the order trace to the bridge end and separate in the
  metric image. Closed sets meeting the trace have closed images
  there, and closed sets missing it stay away from that end.
  Pull back the open sets. This proves 1 and the indicated positive
  cases of 27. The two incomparable points after deleting the
  minimum in the diamond witness failure of 27.
* The order part is precisely the set of points comparable in the
  specialization preorder with some distinct point. It is invariant.
  On its quotient by indistinguishability the group action is rigid
  for chains, and the only other choices are permutations of the
  incomparable points. The compact-open topology on those permutations
  is pointwise convergence. One can test an individual minimal point,
  and any compact set meets only finitely many of the large closed
  discrete antichain. With the finite diamond use singleton tests on
  the two middle points. The action on the metric tag fixing its end
  has its ordinary compact-open topology. Indeed the projection
  collapsing the order has a continuous section choosing a greatest
  point at the end. Tests there pull back, and any test upstairs splits
  into tests on the closed order and the metric projection of the
  compact set. For an open target meeting the order its projection
  includes the end and a collar. A target missing the order gives a
  test away from the end. Permutations within the greatest class
  are invisible. This describes the topology as the initial topology
  of homomorphisms to topological groups, proving 32.

**Bottom extensions.** Adjoin a point $p$ whose only neighbourhood is
the whole space, leaving all old opens open. This is the operation
[open extension](../../content/operators/open-extension.md). Use each
of the following spaces before adjoining $p$.

| Changes before deciding between 14 and 23 | Space |
| --- | --- |
| (4,5,21) | $[0,\omega_1]$ |
| (5,12,17) | the weak star on $\mathfrak c$ intervals |
| (5,15,17) | the sum of $2^{\mathfrak c}$ closed unit intervals |
| (5,17) | the block construction below |

For the last space use arms $D$ indexed by $\mathfrak c$ blocks of
$\aleph_1$ arms each. Use the uniform-ball filter star topology with
exceptional sets allowed to meet **each** block countably. A countable
set of arms is exceptional, so the previous proofs of 12, failure of
29 before the extension, and 32 work. Upon adjoining the bottom
point, compactness restores 29. For 8 a set accumulating without approaching in the
metric must meet uncountably many arms of one block. For 17 assign a
fresh block to each member of a proposed root base of size at most
$\mathfrak c$, and in that block pick a tip it includes. All the
chosen tips can be excluded simultaneously. Thus weight exceeds
$\mathfrak c$ although the size is just $\mathfrak c$.

The bottom extension is compact, contracts to $p$ and is not $T_1$.
All order-zero cover requirements at $p$ are automatic from one cover
member, and $p$ alone serves for the D property. No closed discrete set
can contain an old point. Old points retain their neighbourhoods.
Subspaces containing $p$ are normal since any two nonempty closed sets
contain $p$, and the old spaces are hereditarily normal. Countable
dimensionality is inherited piecewise. For 8, 12 and 21 at $p$ use
its one neighbourhood. For 4 the old points give the ordinal failure.
In the other cases join points to $p$ by arcs ending with a jump to
$p$ from a nondegenerate arc in the old space. For different components
of the sum use two such arcs meeting just at $p$. A bridge at $p$
can be included in these paths. Baireness follows from the dense open
old part. Every homeomorphism fixes $p$ and the old group has precisely
its old topology since compact tests involving $p$ are vacuous. For
the sum of intervals this is the pointwise permutation and product
topology, since compacta meet only finitely many summands.

For the term with 14 leave this component alone. All real functions
are constant, giving 23, and one can include $S^3$ as already explained.
For the term with 23 attach the bridge to $p$. A cozero set in the
bridge approaching $p$ forces any disjoint cozero set to vanish on
the entire original space, so that 23 fails. Adding the bridge leaves
the asserted positive separation and cover properties intact. In any
subspace containing $p$, its neighbourhoods contain the entire old
trace and a short collar. A closed set missing $p$ lies in the tag
away from that end. This gives the same metric separation and
shrinking argument as for the orders. In a subspace missing $p$ the
old and tag parts are open summands. The junction is first countable.
The compact bottom extension and compact tag have compact union, so
29 holds. The old points are precisely the nonclosed points, with
closure the bottom extension. Both closed pieces are invariant.
For compact tests on this non-Hausdorff space the intersections with
the two closed pieces are still compact. The restriction description
therefore proves 32 again.

This completes the list of terms. In particular none of the extra
choices of homeomorphism type made to ensure a fixed point or to
correct the Euler characteristic have been counted as additional
assignments.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
