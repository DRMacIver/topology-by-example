# A perfectly normal nonmetrizable surface under CH

Dow and Tall, arXiv:1607.04756, first page, and Gauld, arXiv:0910.0885,
discussion following Example 5, report Rudin and Zenor’s CH example of
a perfectly normal nonmetrizable manifold. The Houston journal index
(volume 2, 1976, pp. 129–134) confirms the citation. The construction
below uses vertical coordinates. The original paper
was not available for comparison. This proves the negative consistency
direction of TBE-OP-0526 using the existing certificate for CH. The
opposite consistency result of Dow and Tall is a separate question.

## Charts

Use the set of pairs (x,y) of reals. The lower half-plane is present
from the beginning. Add one upward ray at a time, indexing the reals by
ω₁. A chart for S, a countable set of indices already added, is a height
f with values in (0,1]. Its domain, where f < 1, consists of the lower
half-plane and the rays above S. On every vertical line f is increasing
until it reaches 1 and takes every value in (0,1). The chart identifies
its domain with ℝ × (0,1) by (x,y) ↦ (x,f(x,y)). Begin with
f₀(x,y) = 1/(1 − min(y,0)). Use π(x,y) = (x,f₀(x,y)) to collapse the
new rays.

To extend a chart f to g, require g to be continuous in the f-coordinates
and its domain to contain that of f. Then f is continuous in the
g-coordinates, including where it equals 1. For 0 < c < 1 the two strict
inequalities comparing f with c are just the comparisons of g with the
continuous graph g(x,fₓ⁻¹(c)). This also proves that the old domain is
open in the new one.

Countably many compatible charts can be joined by taking a positively
weighted average with total weight one, using a geometric series.
Its domain is the union, and it is continuous in all the old coordinates
by uniform convergence. Along each vertical line every summand is
continuous because it is increasing and omits no intermediate value.
The sum has limits 0 and 1 at the two ends by dominated convergence, and
increases strictly until it reaches 1. Thus it is again a chart.

## Adding the ray over a

Let h be the average of the earlier charts, including f₀. For a continuous
nonnegative function w on the line with zero set {a}, replace t = h(x,y)
at every old point by

    T(x,t) = (t/2) (1 + w(x)/(w(x) + 1 − t)).

For x ≠ a this is an increasing bijection from (0,1) to itself. For x = a
it gives t/2. Complete that line by assigning height 1 − 1/(2 + 2y)
to (a,y) for y ≥ 0. Continue to assign height 1 to the unadded rays.

The crucial freedom is in w. At this stage there are only countably many
requests about countable sets D of old points. For each such D suppose
(a,1) belongs to the closure of πD and no point of D is over a.
We can make the entire new ray lie in the closure of each such D.
First, for points of D whose projections approach (a,1), t tends to 1.
Indeed, for c < 1 sufficiently close to 1 the graph f₀(x,hₓ⁻¹(c)) is
continuous and has value strictly less than 1 at a.

It suffices to meet every basic open set intersecting the interior
of the new ray. Enumerate these tasks for all D together. For a target
(a,q) with 1/2 < q < 1, write q = 1 − 1/(2 + 2r) for r > 0. Choose an
old point from D with coordinate x distinct from all previous choices,
so close to the end that (x,tq) lies in the requested open set. Prescribe
w(x) = r(1 − t). This makes T(x,t) exactly tq. At step n choose x within
2⁻ⁿ⁻¹ of a and w(x) at most 2⁻ⁿ⁻¹. The selected points together with a form a compact set K,
and each selected point is isolated in K. For each of them take a
continuous function on the real line with values in [0,1] which is one
there and zero elsewhere on K. The series of these functions weighted
by the assigned values converges uniformly. Adding the distance to K
gives exactly the prescribed values and a single zero at a. Continuity
along the new ray puts its lower endpoint in each closure as well.

## The surface and its closed sets

Under CH enumerate all nonempty countable subsets of the set of pairs
in ω₁ steps. At each stage attend to all earlier requests that satisfy
the hypotheses above. Give the union the initial topology of π and all
the chart heights. These functions separate points and are
continuous in every chart. Thus the union is Hausdorff and each chart identifies
an open subspace with the plane. Any two points lie in a common chart,
so the surface is path connected.

For any subset A choose countably many points D in A whose projections
are dense in πA. Eventually D has been listed, all its points are old,
and all its first coordinates have been passed. Hence outside one early
chart, every point projecting into the closure of πA belongs to the
closure of A. This implies hereditary separability, since the early chart
is second countable. The surface cannot be metrizable, as a separable
metric space would have a countable subcover of the increasing chart
cover, whereas every countable set of indices is bounded.

## Perfect normality

For a set A choose an early chart as above. For any chart g at least
that late, the map

    P(p) = (π(p),g(p))

detects membership in the closure of A. Indeed, suppose P(p) lies in
the closure of P(A). If g(p) = 1, use the conclusion about π above.
Otherwise restrict to the open set where the last coordinate is below
one. There, forgetting the collapsed height gives the usual chart
coordinates. Hence p belongs to the closure of the part of A in that
chart. The reverse implication follows from continuity.

For separated sets A and B take a common late stage. Their images are
separated in three-dimensional Euclidean space by the closure test.
Pull back disjoint open neighbourhoods. Moreover, every closed set A
is the preimage of the closure of P(A) under its own projection and
is therefore a countable intersection of open sets. This proves perfect
normality.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
