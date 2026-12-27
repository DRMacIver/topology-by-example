# Nadler–Quinn accessibility

For TBE-OP-2072 let X be a compact connected metric space admitting
continuous maps onto the interval with arbitrarily small fibres. Fix p in
X. In the embedding below the image of p is the origin, and the open
positive vertical ray misses the image of X. The closed segment of length
one on that ray gives the access arc.

The sources checked for the proof are A. Ammerlaan, A. Anušić and
L. C. Hoehn, *The Nadler–Quinn problem on accessible points of arc-like
continua*, Adv. Math. 480 (2025), 110491, arXiv:2407.09677, Theorem 1.1
and §§2 and 6, and their *The Nadler–Quinn problem for simplicial inverse
systems*, arXiv:2311.14128, §§3–4, especially Lemma 4.1. The finite
factorisation in `Theorems/Accessible/Factor` uses integer walks. The
planar construction uses nested charts fixing the vertical ray.

## Finite walks

Label successive members of a fine chain by integers, with label zero
at the chosen point. A bonding walk is constant sufficiently far along
each of its two tails, carries zero to zero and has successive differences
at most one in absolute value. Record on each side the successive
expansions of the interval of visited labels. The resulting finite list
is the trace. An extremal trace is represented by the shortest walk
obtaining it. On each straight run the last visit to a level x before
time m is obtained by backing up by the distance from the value at m
to x. This gives a lift along the run and lets us eliminate pauses.

The difficult pattern is a left and a right excursion whose endpoints
are beyond the ranges already covered on the opposite sides, with the
left endpoint positive and the right one negative. These are negative
forks. Stabilise the two traces by passing to refinements. In a fixed
contour a negative excursion on the right that is deeper than any
corresponding left excursion can be lifted along the positive arm of
the contour. Mark all levels reached by such an excursion up to the
last one at which the required depth is still available. On each marked
piece replace the walk by the last available visits on that arm, using
a common visit at the two ends of each return. This raises the lifted
values, preserves the projected walk and preserves the unit bound on
steps. Unmarked negative excursions have already been matched by the
opposite arm. A negative fork surviving composition would force a first
unmatched negative excursion at a marked level. The two successive trace
stabilisations rule out this possibility. The precise lifting conditions,
bounds at a return and the composition argument are in `Contour`,
`Excursion` and `Factor` and their dependencies.

## Subdivision and embedding

Arbitrarily fine interval maps supply real charts, translated to vanish
at p and rescaled. Sample a coarser map on labels of a finer one. Compactness
gives a neighbourhood of each fine fibre on which the coarser reading
varies little. Taking a sufficiently fine subdivision gives slow walks.
Preconnectedness ensures that clamping samples between the extrema of
a chart does not discard any chart values.

For a walk without negative forks, synchronise the two arms by an
increasing staircase that keeps the left reading below the right one,
allowing a small error when a step is taken. Smooth the two readings with
Lipschitz envelopes. The speed estimate across the centre uses both legs,
giving a bound of four over twice the chosen witness radius. A sufficiently
small slope and a sufficiently large radius give the required tracking
error. Tilt the arms apart below the horizontal axis and retain the
positive vertical ray. The result is a continuous injective drawing.
At each refinement uniform continuity on the bounded part of the
previous chart lets us place the new strips inside the appropriate old
ones, with diameters tending uniformly to zero.

For each x use the finite union of closed strips corresponding to its
allowed labels. These compact regions are decreasing. Their intersection
is a single point. Distinct points eventually have labels far enough apart
to give disjoint regions. Closedness of the finite label conditions and
the shrinking diameters give continuity. Compactness upgrades the
injection to an embedding. The strips at p contain the origin, and the
chart construction excludes every other point on the positive ray in
the limit. See `Accessible.pointed_embedding` and `Accessible.accessible`
in `Theorems/Accessible/Limit`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
