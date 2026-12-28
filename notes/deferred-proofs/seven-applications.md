# Seven applications of the new constructions

## Discrete frontiers and dispersion points (2885)

Lipham's Example 1 in *Dispersion points and rational curves*
([preprint](https://arxiv.org/abs/1904.04463v8), pp. 3–7 and 9) describes the
use of jumps in a fan. Here each graph spans all columns of Cantor space.
In each positive rational height interval draw one closed graph with
vertical intervals at a dense countable set of jumps. Make all jump columns
distinct across all graphs. For the j-th jump, take the bit immediately
after the first disagreement with its column as the j-th binary digit of a
height, allowing both digits at the column itself. Fill the jump intervals, remove all these
graphs and restore one interior point per jump avoiding every other graph.
Attach the common vertex at height zero.

After removal of the vertex a connected set lies in one column and misses
a dense set of heights. To see connectedness before removal, consider a
putative separation and its open representatives in the product. In
columns with no jumps only countably many heights were removed. The
positive heights touching both open sections in such columns form a
nonempty Gδ subset of the product. It lies in the union of the graphs,
so some open rectangle meets this set nontrivially and only on one graph.
Choose heights on opposite sides of a contact in the two opens. Nearby
jump columns have their entire jump between these heights. The restored
point lies in one open. Passing to a nearby column without jumps, choose
the value of the jumping digit to put the graph outside the interval
from the restored height to the height in the other open. This interval
still has a contact, a contradiction.

Within a clopen cylinder the regions above and below each graph have
discrete frontiers, since the jumping digit separates the restored point
from all other nearby restorations on that graph. These cuts give a base.
The compactification argument works for any second countable metrizable
space with such a base. Recursively add cuts to refine basic neighbourhoods
and separate disjoint finite intersections of closed sides. Separate
closed sets first by a countable cover with small frontiers, subtracting
earlier opposite closures. Locally the new frontier lies in a finite
union of the old ones. At each stage preserve the decisions of free
ultrafilters on the earlier frontiers. In a separation task prescribe
the trace there by one old intersection. For a base task isolate points
of those frontiers in a locally finite family with disjoint closures,
then use a single extra cut for the remainder.

Identify two ultrafilters if every finite intersection of sides in
one meets every such intersection in the other. Separation tasks give
transitivity and Hausdorffness. The quotient is compact and second
countable, with the original space dense and embedded. Each cut has
only countably many boundary classes. Principal ultrafilters there
give a countable set. A free one containing that frontier has only
countably many possible records up to that stage, since at most one
member of each disjoint family can be selected. Its later decisions
are determined by that record. Thus any two distinct points can be
separated by a countable set, as the problem requires.

## Two Moore space and covering questions (3678, 4081)

Fearnley's negative answer to 3678 is recorded in
[Proc. Amer. Math. Soc. 127 (1999)](https://doi.org/10.1090/S0002-9939-99-04876-5).
The construction here takes its cue from the abstract and the discussion by
[D. L. and L. Fearnley](https://doi.org/10.1017/S0004972710000419).
Use one clopen copy of the eventually zero binary sequences at every
finite list of labels, where labels are binary sequences with infinitely
many ones. A branch point sees a tail of copies along its branch. In
each such copy keep the sequences whose first difference from the next
label is even. These sets are clopen. The tail sets and shrinking cylinders
give a development. Cylinders grouped by length and depth give a
σ-discrete π-base.

In a Baire Moore dense extension, apply Baire category inside the open set
representing each copy. At level n take the open sets with cylinder trace
refining a member of the n-th development cover and specifying a one
beyond n. Their union is dense there. A point common to the unions gives
compatible prefixes by density, hence a label, and lies in the closure
of both parity classes. Follow the labels recursively down a branch.
No neighbourhood with the prescribed tail trace can contain the closure
of a smaller neighbourhood of its branch point, contradicting regularity.

For 4081 the source is Kurosaki, *Topology Proceedings* 65 (2025), 155–160.
We used [Nyikos, Example 2](https://people.math.sc.edu/nyikos/antiD.pdf),
a sketch. Take two copies of the sequences in ω₁ and isolated points
encoding interleaved finite prefixes and an assignment of natural values
to functions on sequence space. A neighbourhood on a copy specifies
a cylinder and finitely many functions constant there. Include isolated
points with that prefix on the given side which match those values.
A characteristic function test gives clopen refinements.

For each open cover use the shortest refining cylinder at each point.
On each side these cylinders partition the copy. Test their length
function in the chosen neighbourhoods. Together with the uncovered
singletons this gives three disjoint families. Near each point also
test the opposite length and take a longer prefix. Interleaving now
bounds each coordinate of any opposite prefix by a countable ordinal,
giving local countability. To separate the copies, one would have to
choose disjoint neighbourhoods on the two sides. Code the functions
used by distinct binary sequences and colour each point by a common
length and a finite table of the requested values distinguishing its
finitely many codes. There are countably many colours. Mark realised
prefixes of each colour at the required length, then mark shorter
prefixes with uncountably many marked successors. If every root is
unmarked, recursive avoidance of countably many successors misses every
colour. A marked root gives two interleaving prefixes of the same colour.
Their common table supplies an isolated point of intersection.

## Property of Kelley (2903)

For a subcontinuum K of an inverse limit of permutation maps, count
the marked points in its interval projections. These counts decrease
weakly since each bonding map acts injectively on the marks. Beyond
stabilisation, marked points of one projection lift uniquely to marked
points of the next. A Vietoris neighbourhood of K requires containment
in an open set U and finitely many open hits. At a sufficiently late
stage the projection of K misses that of the complement of U, and
covering that projection of K guarantees the hits, by the cylinder
basis and compactness.

Take a point y projecting sufficiently near this interval. Enlarge the
interval by the smallest amount needed to include the projection of y,
avoiding new marks and the projection of the complement of U. Lift it
inside a monotonicity interval about the next coordinate of y. Either
this lift misses the marks and maps onto the whole interval, or it
meets a mark of the next projection of K. In the second case replace
the lift by the interval hull of that projection and the next coordinate
of y. Its image is exactly the preceding hull. After a lift misses the
marks, all later lifts miss them as well. These surjective restrictions
give a subcontinuum through y in the specified neighbourhood. This
adapts [Beane, Theorem 4.20](https://scholarsmine.mst.edu/doctoral_dissertations/1885/)
and works for two marks as well as larger finite partitions.

## Two closed shore sets (3336)

The award is attached to the independent
[folded fan](../algebraic-topology/parcels/folded-fan.md). This is a second
proof.

[Bobok, Marciňa, Pyrih and Vejnar](https://doi.org/10.1016/j.topol.2013.10.020)
announce a planar example. The following construction only claims the
required dendroid. Join copies of [0,4] indexed by binary sequences at
their origins. Mark heights 1 and 3 for bits zero and one respectively.
At a marked height identify points at equal distances d on either side
if d ≤ 1/2 and d ≤ 1/(n+2) whenever the indexing sequence disagrees
with the bit at n. The relation is closed. At most one mark on any arm
has a positive fold radius, so each arm is an arc or a triod. Splitting
the arms by a clopen cylinder gives two compact subspaces meeting only
at the root. Each subcontinuum intersects each part in a connected set
or the empty set. By nested intersections this holds on each individual
arm. A subcontinuum missing the root lies on a single arm. These facts
give hereditary unicoherence, hence a dendroid.

For either mark, approximate each sequence by one agreeing below N and
then constantly the corresponding bit. Deleting the open interval of
radius 1/(N+2) about the mark on this approximating arm leaves a connected
image through the root missing that mark. These images together are dense,
so finite unions give arbitrarily close approximations. Yet a sufficiently
dense continuum meets neighbourhoods of two tips with different first
bits. It must pass through the root, and along either such arm it passes
through at least one unfolded mark. The union fails the shore condition.

## A monotone image and Jones's set function (4035)

The result is recorded by
[Illanes and Leonel](https://doi.org/10.1016/j.topol.2017.08.012).
We used a separate construction. Form an inverse limit S of squares with
first coordinate t fixed. For a sequence cₙ with dense tails put

    r = max ((n+1)|t−cₙ|, 4|z−3/4|),
    gₙ(t,z) = min (2z, |2 min (r,1)−1|).

Use gₙ as the new height. Halving height gives right inverses. Projection
q onto t is open with connected fibres. Every subcontinuum of S contains
the entire fibre through each of its interior points. Otherwise prescribe
one cylinder inside and a second cylinder in the complement over a common
open interval of t values. Lift their heights to a late stage by halving.
Choose cₙ in the interval with margin 1/(n+1). Over cₙ the first height
u has preimages at (7−u)/8 and u/2. Connectedness forces the projection
of the subcontinuum through the level r = (1+v)/2 for the second height v,
and that level maps into the forbidden cylinder.

Consequently T(A) is the saturation of A by q. Its continuity follows
from the two Vietoris tests by openness and closedness of q. Collapse
the arc of zero-height threads to a. Every continuum neighbourhood
downstairs pulls back to one containing a fibre, so T({a}) is the whole
quotient. The image of the fibres above [1/2,1] contains an open set
away from a. For any other point b of the image of the fibre at zero,
T({b}) misses that open set. Continuity would isolate a in this
nondegenerate connected image, a contradiction.

## Orbit equivalence (1997 and a special case of 0187)

For a continuous action on a Polish space with Fσ orbit relation, exhaust
that relation by increasing closed sets containing the diagonal. This
applies to σ-compact groups by projection over compact sets. Equality
of orbit closures is Gδ by tests against a countable base. If it differs
from orbit equivalence, choose x and y with equal orbit closures in
distinct orbits. Recursively choose a closed neighbourhood of x and a
translate of it inside the previous neighbourhood. Make their images
under every earlier finite choice of translates small, and keep opposite
branches outside the current closed set even after all those choices.
For the latter, take a translate of y near x, then approximate it by a
translate of x. Only finitely many closed conditions arise at each step.

The nested sets define a continuous embedding of binary sequences.
Agreeing tails give translates, while disagreement at arbitrarily late
stages excludes orbit equivalence. This proves the strong dichotomy.
The integer translation action on its one-point compactification fails
the transitivity condition in 1997, as suggested by issue #46. The result
is specific to that formulation. For 0187 and a countable group the list
of translates, each repeated infinitely often, reduces orbit equivalence
to the permutation action on sequences. The general case remains open.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
