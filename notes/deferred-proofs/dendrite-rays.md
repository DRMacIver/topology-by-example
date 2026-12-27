# Isolation of dendrites under monotone surjections

Problem 3617 has the affirmative answer of V. Martínez-de-la-Vega and
C. Mouron, *Monotone classes of dendrites*, Canad. J. Math. 68 (2016),
675–697, [Theorem 1.1](https://doi.org/10.4153/CJM-2015-027-1).
We adapt the finite comparison and coding arguments. A Hausdorff
monotone image of a dendrite is itself a dendrite, so the same answer
holds with arbitrary Hausdorff competitors.

The [order comparison and finite case](better-quasi-order.md) and
[pruning at accumulation points](dendrite-arms.md) reduce the infinite
case to an arc with infinitely many branch points. Use the
[ordered insertion argument](dendrite-combs.md). The crucial
distinction is between a countable collection of successive branch
sequences and a sequence with arbitrarily late alternative continuations.

Consider on an infinite arc the classes of branch points joined by only
finitely many intervening branch points. An infinite such class yields
an oriented harmonic sequence of consecutive branches (choose one of
the two infinite tails from a point, then its successive nearest
neighbours). Otherwise the class order is infinite and dense, because two adjacent
finite classes would be one. In this case one can choose an increasing
sequence a_n of branches with a rich open gap within each (a_n,a_(n+1)),
containing a strictly increasing sequence of branches and also a branch
above that sequence. This avoids the issue of descending-only sequences
in a general rich gap, and requires no topological assumptions about
limits. A harmonic sequence is also allowed to be selected independently
of the initial arc in the case of uncountably many such sequences in X.
Any sequence of successive branches with each middle point between its
neighbours lies on a common arc by induction and compactness of the
closed upper cones.

## Three cases for recognition

Use successive branch sequences b in which each b_(i+1) is strictly
between b_i and b_(i+2), and each pair of successive terms has no
intervening branch. The intrinsic bit at b_(i+1) is the two-extra-
directions test for that triple. The bit is unchanged if the outer
two points move farther out in the same directions. All such sequences
lying between two specified branch points (first point specified and
last bound specified, in that orientation) form a countable family as
the pair uniquely determines the successive terms. The sequences
uniquely determined by their first two terms form another countable
family. In every countable family choose a bit row by diagonalization
which differs from that of every member, on any prescribed infinite
subsequence of positions.

If the native gaps are rich, put a whole code of type ℕ followed by
one last marker into the first reserved gap. Between its first marker
and last marker there are precisely the indicated successive terms,
so use diagonalization against the bounded sequences of X.

If there are only countably many successive branch sequences in X and
one is available, use that harmonic tail as a_n. Insert a singleton
code before every a_n from N onwards. Then the successive sequence
starting at a_N alternates between original labels and the inserted
ones. Use the chosen bits on the inserted terms to diagonalize against
all sequences in X.

If there are uncountably many sequences, one sequence is not determined
by any finite prefix, since finite prefixes are countable. It has
arbitrarily late points at which an alternative continuation starts
into a side direction. Consecutiveness of the two distinct next
branches forces distinct directions there, by the median criterion.
Take such a point in the first reserved gap, leaving it spare. Use
the alternative continuation as a secondary spine, placing the terminal
code of type ℕ in its side subtree. Insert before a_N a single rational
spine with this terminal code as its sole side at zero. In Y this side
has its own display. Every branch above its first marker is a marker,
so the successive sequence is uniquely determined by its first two
terms. Diagonalize against this last countable class in X.

For recognition it is cleaner to argue from assumed isolation. Whenever
a separated order fits into X and contains a copy of an arc-dense order
of X, its realization Y gives mutual monotone surjections as above.
Isolation then gives a homeomorphism back to X. Transporting the cuts
along that homeomorphism produces a dense display directly in X, so
all three recognition arguments take place inside X.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
