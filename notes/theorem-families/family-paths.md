# Local contractions and simply connected neighbourhoods

This is an informal witness argument for ranks 376, 401 and 883 in the
first thousand triples. The same space works for all three. It is
compact metrizable, LC and LC¹, yet one point has no simply connected
neighbourhood, even if the neighbourhood need not be open. Thus the
proposed implications fail with separation assumptions as strong as
compact metrizability. This argument does not require a separation
axiom to be added to the definitions of LC or LC¹.

## A shrinking sequence of pinched discs

Use a square Q = [−1,1]² as a closed disc, with marked centre 0 and
boundary vertex e = (1,0), subdividing the edge at e. Its marked radius
is R = [0,e]. Identify 0 and e to a point p. In the resulting pinched
disc D both the boundary and the marked radius give embedded circles.
They intersect only at p. There is a strong deformation retraction
onto the radial circle which sends the boundary circle to p at the
end. In the square, use the straight homotopy from the identity to

$$
r(x)=\|x\|_\infty e .
$$

This fixes R pointwise and takes the entire boundary to e at the end,
so it descends to the quotient.

Take copies Dₙ for positive integers n with common point p. Identify
the boundary circle of Dₙ with the radial circle of Dₙ₊₁ by a piecewise
linear homeomorphism preserving p. Denote this shared circle by Lₙ.
Write L₀ for the radial circle of D₁. The topology on the resulting
space X tests openness on every Dₙ and additionally requires any open
containing p to contain Dₙ in full for all sufficiently large n.
Write Tₙ for the union of Dᵢ over i ≥ n and Hₙ for the union over
1 ≤ i ≤ n. Then Hₙ ∩ Tₙ₊₁ = Lₙ.

For compact metrizability, first form the shrinking wedge of the
pinched discs before identifying consecutive circles. Give each disc
a compatible metric of diameter at most 1/n and use sums of distances
to p between different discs. This wedge is compact by the tail
condition. The equivalence relation for the circle identifications
is closed. Apart from the diagonal it is given by the graphs of
the identifying homeomorphisms and their inverses. Indeed no point
other than p can undergo two successive identifications. Each graph
is compact and any sequence passing to unboundedly late graphs
converges to (p,p) along indices tending to infinity. Thus the
quotient is compact Hausdorff, and is metrizable as a Hausdorff
continuous image of a compact metric space. Its quotient topology
is exactly the stated one.

Each Dₙ embeds by compactness and the absence of further identifications
within it. The finite heads are finite polyhedra with the circles as
subpolyhedra. One can triangulate each square with R a subcomplex
and subdivide until 0 and e have disjoint closed stars before
identifying them. Subdivide the finite pieces compatibly along the
gluing circles. Both Hₙ and Tₙ₊₁ are closed by compactness. Off p
every point has an open neighbourhood in a finite head, so has
a basis of contractible open neighbourhoods.

## Small tails contract inside larger ones

Each Tₙ strongly deformation retracts onto Lₙ₋₁. Use the deformation
of one pinched disc at a time, starting at infinity. More precisely,
for k ≥ n use the interval of times

$$
[2^{n-k-1},2^{n-k}]
$$

for the deformation of Dₖ. At those times fix all the earlier discs
of Tₙ. On Dₖ use its deformation with time rescaled linearly. On Dₖ₊₁
use its final retraction onto Lₖ followed by the current deformation
of Dₖ. On every later disc use the constant p.

These formulas agree on shared circles. The earlier interface is
fixed, the retraction on Dₖ₊₁ fixes Lₖ and sends Lₖ₊₁ to p, and all
maps fix p. They also agree at each junction of time intervals because
the retraction of Dₖ collapses Lₖ to p. On each time interval closed
pasting applies to the finite earlier pieces, Dₖ, Dₖ₊₁ and the
remaining closed tail. Set the map at time zero to the identity.
Away from p, a neighbourhood in a finite head is fixed for sufficiently
small times. At p, for any neighbourhood take a closed tail Tⱼ
contained in it. For all sufficiently
small times only points of Tⱼ can move, and their images remain in
Tⱼ. Thus an open neighbourhood inside the prescribed neighbourhood
stays inside it at these times. This proves continuity at time zero.

Given an open neighbourhood U of p, choose n with Tₙ contained in U.
The circle Lₙ in the finite head Hₙ has a relatively open neighbourhood
W inside U ∩ Hₙ strongly deformation retracting onto Lₙ. For example,
after sufficiently fine subdivision use the open star of the circle
as a full subcomplex. Renormalising barycentric coordinates on its
vertices gives the retraction, with straight interpolation on each
simplex.

The union V = W ∪ Tₙ₊₁ is open in X by the two-piece closed cover,
since the entire interface Lₙ lies in W. Deform V to Tₙ₊₁ by the
deformation on W and the identity on Tₙ₊₁. Then deform Tₙ₊₁ to Lₙ
by the tail argument. Finally Lₙ bounds the square mapped into Dₙ,
so this circle contracts in Dₙ, which lies in U. Thus the inclusion
of V into U is nullhomotopic, proving LC at p. Also V is path connected
since it deforms to a circle. Nullhomotopy of the inclusion makes
every loop in V nullhomotopic in U, equivalently any two paths in V
with the same endpoints become homotopic in U relative to the endpoints.
This gives LC¹.

## An unavoidable circle

Any filling in X of the loop going once around Lₙ for n ≥ 1 has
image containing all of Dₙ. To prove this, take an interior point
z of the nth square outside the marked radius. Its image in X has
no other representative. In the punctured square, using complex
coordinates, define

$$
g(x)=\frac{x-z}{|x-z|}\,
     \frac{|r(x)-z|}{r(x)-z}.
$$

The function has values in the unit circle and is constant 1 on R.
It therefore descends to Dₙ minus z. On the outer boundary it has
degree one for the positive orientation. The first factor winds
once around z and the second extends over the square.

This gives a circle map on all of X minus z. Use 1 on earlier
discs, g on the nth disc, and on Dₙ₊₁ use the radial retraction
onto Lₙ followed by the boundary values of g. This is 1 on Lₙ₊₁,
so take 1 on all later discs. These are continuous by closed pasting
as in the deformation argument, with the earlier and later parts
constant. A filling missing z would give a degree-one boundary
map extending over a disc. Hence every filling contains z. The
image of a filling is compact and therefore closed in X, so it
contains the closure of the square interior off R, which is Dₙ.

If a simply connected neighbourhood of p existed, it would contain
some whole Lₙ. Filling that loop in the neighbourhood forces Dₙ
into the neighbourhood, in particular Lₙ₋₁. By finite descent it
contains L₀. But X = T₁ retracts onto L₀, so this last loop cannot
contract there. This contradiction proves the assertion even for
neighbourhoods which are not open.

Consequently X fails both local simple connectedness and local
contractibility in the open-basis sense, as well as both corresponding
weak local properties. Metrizability gives R₀, T₁ and collectionwise
Hausdorffness. For the last property take disjoint balls about
points of a closed discrete set using radii less than half their
distances to the remaining points.

## A second, T₁ construction using the descending circles

For 376 and 401 one can avoid the geometric construction. Take the
[descending circles](../../content/spaces/descending-circles/index.md)
X and any label set C of cardinality continuum. On Y = X × C use as
a basis the inverse images of opens in X under the projection q,
with arbitrary finite sets of individual points removed. This is T₁
and q is continuous and open. Over each point of the image of an
open W in Y, W contains all but finitely many labels.

Suppose A is T₁ of cardinality at most continuum. Given a continuous
map F from [0,1] × A into q[W] and prescribed continuous lifts at
times zero and one into W, there is a continuous lift agreeing with
these endpoint maps. At interior times choose distinct labels over
each particular value of F. There are enough since just finitely
many labels can be forbidden there. The resulting lift is continuous
since the inverse image of each singleton is closed. Indeed it
consists of the two closed endpoint fibres and at most one interior
point, and continuity of F already handles all open conditions on
the projected coordinate.

For a neighbourhood in Y take an open W inside it about the given
point. In q[W] take a smaller neighbourhood whose inclusion contracts
in q[W], possible by LC for X. Intersect W with the preimage of that
smaller neighbourhood. The inclusion of this intersection into W
contracts by lifting the given contraction after precomposing with
projection, prescribing the inclusion and a constant as endpoint maps.
Thus Y is LC and therefore LC¹.

If W were simply connected then q[W] would be simply connected.
It is path connected, and two paths with common endpoints lift to
paths with prescribed common endpoints by taking A a singleton
above. Project a homotopy relative to the endpoints back down.
But at the distinguished point of X no neighbourhood is simply
connected. Consequently above it Y has no simply connected open
neighbourhood. This rules out both local simple connectedness and
local contractibility.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
