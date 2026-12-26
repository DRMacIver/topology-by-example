# Open sets with ultrafilter endpoints and TBE-OP-11324

Clontz and Williams, [*Separation axioms among US*](https://arxiv.org/abs/2502.16764v1),
Example 4.5, motivated the use of two limits of a free ultrafilter
and the coincidence test. The [interval spaces](../../content/families/ultrafilter-intervals/index.md)
use overlapping intervals to allow nonconstant paths.

Put a copy of the free ultrafilters of the natural numbers on each
side of every point of the real line. Approach the point through
overlapping intervals shrinking towards it. A free ultrafilter contains
one residue class modulo three, and the intervals with indices in that
class are pairwise disjoint. Sending each of them to its index gives a map
to $\beta\mathbb N$ that is continuous at the ultrafilter point.
Convergent sequences in $\beta\mathbb N$ are eventually constant, so a
sequence converging to an ultrafilter point is eventually equal to it.
Ordinary points retain their usual paths.

An interval together with the inward fibres at its two ends is compact.
Omitting both fibres over an interior coordinate keeps the set compact,
since an ultrafilter on it whose projection converges to that coordinate
converges to the ordinary point. This gives compact open neighbourhoods at
the ordinary points.
In the subspace associated with an open set, connectedness detects when
the set is an interval and compactness detects finite unions of bounded
open intervals.

For TBE-OP-11324 take a bounded open interval. Its space has unique
sequential limits, a compact open basis and nonconstant paths. Two maps
out of $\beta\mathbb N$ coincide exactly on $\mathbb N$, witnessing
failure of $K_2$-Hausdorffness.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
