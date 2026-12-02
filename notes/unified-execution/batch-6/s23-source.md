# S23: iterated radial sine insertion

The S23 contract asks for one arcless hereditarily decomposable continuum.
Nadler 2.27, pp. 28–30, constructs one by inserting sine continua at a diagonal
schedule of points from countable continuumwise-dense sets. Its illustrations
use a one-sided sine insertion. The actual construction here uses a radial
variant: replace p in a metric continuum X by the set of (x,y) with y in [-1,1]
and x = p or y = sin(1/d(x,p)). Both local sides oscillate when p lies in an arc.
This is a distinct construction; no homeomorphism to the illustrated example
or planar realization is presumed. Root approved this scope from S23's explicit
one-representative requirement.

## Proof route and prerequisites

The radial graph relation is closed by pulling back the canonical closed sine
relation along (x,y) ↦ (d(x,p),y). It gives a compact actual replacement, an
onto projection, an interval fibre over p and singleton fibres elsewhere.
Projection is an actual homeomorphism off that fibre. The canonical compact
closed-map connected-fibre theorem gives connectedness.

Two additional proved mechanisms control iteration. A path meeting the inserted
fibre remains over p, by composing with (d(-,p),y) and applying the existing
sine-path obstruction. A compact connected subset meeting both the fibre and
its complement must contain the entire inserted interval: its distance image
contains a small interval, and sine takes every height arbitrarily near zero.
Thus restriction to every subcontinuum has connected fibres. This stronger
restriction property is the hereditary-decomposability interface.

The countable-selection prerequisite is proved using compact sets with injective
continuous real coordinates. Baire category and boundary bumping show that
rational-coordinate points meet every nondegenerate subcontinuum. Such covers
are also proved to survive a single point resolution, by restricting old pieces
a fixed positive distance from the exceptional point and adding the new interval.

The infinite construction now uses simultaneous countable resolutions instead
of a finite diagonal schedule. For a countable continuumwise-dense set D, take
the closed subset of X times [-1,1]^D imposing the radial sine relation at each
distinct point of D. Every exceptional fibre remains an interval: only its own
coordinate is free. Compactness follows from the actual closed product model;
atomicity reduces to the single-point theorem by forgetting all other heights.
Root approved this further source variation. No identification with the source's
finite diagonal presentation is claimed.

Rational-height points on all newly inserted intervals form the next actual
countable continuumwise-dense set. A nondegenerate subcontinuum either lies in
one exceptional interval or has nondegenerate projection. In the latter case
the old selected set meets the projection, and atomicity puts the whole
corresponding interval in the subcontinuum. Thus each successor has the required
selected set without a finite-history avoidance argument. Every path projects
to a point because a nondegenerate projection would meet a selected point and
violate the single-point path obstruction. Iterating makes every coordinate
of a limit path constant.

Hereditary decomposability is proved using compact monotone images of
indecomposable spaces. An indecomposable subcontinuum of a successor has
indecomposable projected image. Hereditary decomposability of the preceding
stage makes that image a singleton. The subcontinuum then injects into a
real height coordinate and is degenerate. For an inverse limit, restriction
to the actual coordinate images of any subcontinuum gives onto hereditary
monotone bonds. Its projections have connected fibres. Thus an indecomposable
subcontinuum has singleton images in every coordinate and is itself a
singleton. The actual chosen limit also has an explicit existence theorem
for a cover by two proper subcontinua. All construction and decomposition
steps are proved; none is an assumed existence oracle.

## Completed evidence and remaining scope

All eleven modules compile and pass focused lint without warnings. The actual
simultaneous product model, atomicity, next-set construction, infinite iteration,
nondegeneracy, arclessness and hereditary decomposability are complete. The
seven direct property proofs and three custom results are written, together
with the space definition and six general theorem pages. The single scratch
overlay validates, settles all 57 main properties without contradictions,
and produces 2,007 assertion lines with the real generator. That endpoint
builds without warnings. Root's independent mathematical review of all eleven
modules and separate review of all seventeen reader pages pass. The source
variation was also checked visually against the primary source. S24 universality and
Miller's original CH Cantor-strip construction remain subsequent parcels in
this lane.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
