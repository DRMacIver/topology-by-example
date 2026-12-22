# What the cardinal gap buys

## Local choice

Consider a proper filter F containing the cofinite sets. Say a sequence of
members A(n) approximates B in F if each element of B belongs to all
sufficiently late terms. We want a single member of F contained in
infinitely many A(n).

This [thinning property](../../../content/theorems/gap-filter-thinning.md)
is equivalent to two conditions together.
Every countable family in F has a pseudointersection in F, and F has
the gap property. For necessity apply thinning at the whole set to
the initial finite intersections enlarged by the first n integers,
then to complements of the intervals from n to h(n). For sufficiency
take a pseudointersection C inside B. Arrange a subsequence whose
nth term contains the first n positions of B. Beyond a cutoff h(n)
it contains all of C. Intersect C with a filter member missing
arbitrarily late intervals from n to h(n).

For the scale construction when 𝔟 < 𝔡 the base is decreasing modulo
finite and has length 𝔟. Every countable set of indices has an upper
bound by regularity. Thus the constructed Menger filter has thinning.
In particular any specified sequence of approximations to a label
can be thinned to have a common lower label, provided the labels form
a filter base.

There is a [sharp simultaneous version](../../../content/theorems/gap-filter-simultaneous.md).
For fewer than 𝔟 sequences approximating a common B, we may use one
subsequence of indices and one lower set for all of them, discarding
a finite initial segment separately in each sequence. The scale
filter has this property. A single family of 𝔟 sequences of cofinite
sets approximating ℕ defeats this conclusion for every free filter.

## The selection still needed

Consider first 𝔟 = ℵ₁ < 𝔡. Index a filter base by the countable
ordinals using the basic sets of the scale filter with finite initial
segments removed. Fix a point x and a target S containing uncountably
many approximations to the label of x at each finite precision. Pick
a strictly increasing sequence in S, the nth point passing the first
n tests at x. Its supremum is a countable limit ordinal. Thinning
preserves this supremum and gives a common lower label, so this one
request has a suitable ladder.

The [ladder construction](../../../content/theorems/stationary-escape-k-menger.md)
needs a family fixed before S is given. It needs to meet every such
target infinitely often at the requested endpoint, while controlling
the number and location of ladders below each countable ordinal.
In particular, taking a ladder separately for every request does
not give the bounds on compact sets used in the proof.

### Why the limit stage must be free to vary

Here is an informal calculation for a stronger local requirement.
Fix a countable limit δ and an endpoint x. In the array below, ask
for a family of ladders at δ approaching the label of x, each with a
common lower label for its points. Every increasing sequence from
the array cofinal in δ and approaching the label of x should meet
some ladder in the family infinitely often. The minimum size is 𝔟.

Indeed, let B be the label of x. Pick distinct k(n) in B. The labels
B ∖ {k(n)} belong to the filter and approximate B. Thin once and
renumber so they all contain a fixed lower label. In the interval
below δ arrange disjoint rows of points y(n,j), each row increasing
and cofinal in δ, with label B ∖ {k(n)} throughout row n. Require all
points of row n to be above the nth term of a fixed sequence increasing
to δ. Place the array in a cofinal subset of δ of order type ω,
allowing these filter members as repeated labels alongside the
original base. For the lower bound it suffices to
consider targets choosing one point per row in increasing order.

Every ladder approaching B meets each row in a finite set, since it
eventually passes the test at k(n). Bound the column indices of those
points by a function of n for each ladder. For fewer than 𝔟 ladders
there is a common eventual bound. Choose one point from each row
beyond that bound and above all preceding choices. This target
meets each proposed ladder only finitely.

Conversely, take an unbounded family of 𝔟 increasing functions f. For each f
take the points with j ≤ f(n) in row n, over all n. This is a ladder,
since bounded initial parts meet only finitely many rows and each
contributes finitely many points. It approaches B and has the same
lower label. Any target meets infinitely many rows, since it too
meets each row only finitely. For each n take the first occupied
row r(n) ≥ n and a column j(n) in which the target meets this row.
Some f exceeds j(n) infinitely often. Then f(r(n)) ≥ f(n) > j(n)
at these indices, so its ladder meets the target in infinitely many
distinct rows.

This calculation concerns only the displayed array. The global
construction can choose the limit stage to suit an uncountable
target. It need never guess all the countable targets at one stage.

## Restricting the approximations

One might partition the points and require convergence only for
injective approximating sequences with a common lower label whose
terms have the same colour as the endpoint. With fewer than 𝔟 colours
this still [contradicts k-Menger](../../../content/theorems/gap-filter-convergence.md)
when the coordinate tests are open.

Fix fewer than 𝔟 compact sets and a function g. Restrict attention
to points outside all the sets whose labels miss [n,g(n)] for
arbitrarily large n. For each colour and each finite test that has
a compact bound in this restricted class, record one such bound.
There are fewer than 𝔟 recorded compact sets, so the gap argument
still gives an endpoint x in the restricted set outside them all.
No test at x within its restricted class is compactly bounded.
Take the tests given by the first n positions of its label. By the
finite-block lemma choose finite subsets of these tests with union
T having no compact bound. Some neighbourhood of x misses infinitely
many points of T, since otherwise T together with x would be compact.
Any injective sequence of missed points approximates the label of x,
since the first finitely many blocks are finite. Thin to a common
lower label. In a well-order an injective sequence has an increasing
subsequence, so requiring increasing ranks alone does not help.

For ℵ₁ < 𝔟 the [lower bound on compact cofinality](../../../content/theorems/compact-cofinality-groupable.md)
already rules out a construction with only ℵ₁ compact bounds.
Moreover [stationary escape forces 𝔟 = ℵ₁](../../../content/theorems/stationary-escape-bounding.md).
The local results above still apply at the larger cardinal. They
neither produce the required compactly coherent example from 𝔟 < 𝔡
alone nor rule it out.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
