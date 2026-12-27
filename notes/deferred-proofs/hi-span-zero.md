# Chainability of hereditarily indecomposable continua

TBE-OP-0350 and its planar special case TBE-OP-0516 ask whether a
hereditarily indecomposable metric continuum of span zero is chainable.
Both answers are affirmative. The implication already follows from
surjective semispan zero. The proof adapts the stairwell argument of
L. C. Hoehn and L. G. Oversteegen, *A complete classification of homogeneous
plane continua*, Acta Math. 216 (2016), 177–216,
[Theorem 1 and §8](https://arxiv.org/abs/1409.6324v2). The folding argument
uses finite families of closed sets in the given continuum. Continua in
the two questions are nondegenerate.

## Passing to equal projections

Let $X$ be hereditarily indecomposable. A continuous map $g$ of a continuum
onto a subcontinuum of $X$ is confluent. To see this, suppose a component
over a subcontinuum $H$ of the image misses the fibre of a point $y$ of
$H$. Separate it from that fibre by a relatively clopen set in $g^{-1}H$.
Take an open neighbourhood of that clopen set whose closure misses the
rest of $g^{-1}H$. Boundary bumping gives a subcontinuum meeting both the
component and the frontier of this neighbourhood. Its image meets $H$,
leaves $H$ and misses $y$. This contradicts nesting of intersecting
subcontinua.

Suppose a subcontinuum of $X^2$ misses the diagonal and has first projection
contained in the second. Minimize it under these conditions by intersecting
descending chains. For a first coordinate attained on the intersection,
each member of the chain meets the corresponding closed second fibre.
Compactness preserves this intersection. Restrict the second projection to a component over the
first image. By confluence this smaller continuum still satisfies the
inclusion. Minimality gives equality of the projections, contradicting
span zero.

## From distant pairs to interval maps

Fix $r>0$. In the compact set of pairs at distance at least $r$, every
component misses some horizontal slice. A finite clopen cover suffices to
witness this. Take a walk with small steps visiting the finitely many
heights of the missed slices, duplicating the last vertex if necessary
to make the number of steps odd. Require the steps to be shorter than
$r$ and small enough to preserve membership in all the clopen sets
whenever both pairs are distant.

At each step colour the points far from the current vertex according
to whether the visits assigned to all their clopen sets are still in
the future. The colour is unchanged at consecutive vertices whenever
both colours are defined there. After alternating the names of the
colours, the chosen closed sets at the two ends are empty.

Replace each step by three successive choices of labels, with closed
exceptional sets obtained by intersecting opposite colours. A label is
allowed only within $2r$ of its vertex. Adjacent choices agree to within
one index at the shared exceptional set. Use the Krasinkiewicz–Minc
fold for two disjoint closed sets to combine three choices, keeping
their labels on the three closed pieces of the fold. The overlaps can
be placed in the open regions of compatibility, since incompatible
labels occur on finitely many closed intersections. Require the second
overlap to miss the next exceptional set as well. This splits that set
between the right piece and the union of the other two without overlap.
Transport the two
remaining choices along the chain in this way until its length decreases
by two. Induction yields a closed cover by label sets, with intersecting
sets carrying labels differing by at most one.

For each threshold $k$ choose a continuous function into the unit interval,
zero on labels at most $k$ and one on labels at least $k+2$.
For labels $i$ and $j\ge i+2$, each term at the first point is at most
its value at the second, with strict inequality at $k=i$. A fibre of the sum
can therefore use at most two consecutive labels and has diameter at most
$5r$ by the triangle inequality. Take $r$ sufficiently small to force a
nonconstant map as well as the prescribed fibre bound. Its image is a
nondegenerate compact interval, which rescales onto the unit interval.

The reusable results are in [HISpanZero](../../lean/TopologyByExample/Theorems/HISpanZero/).
The [two catalogue proofs](../../lean/TopologyByExample/OpenProblems/Resolved/HISpanZero.lean)
use exactly the required interval-map definition of chainability.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
