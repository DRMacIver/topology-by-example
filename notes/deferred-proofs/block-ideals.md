# Finite blocks and positive sets

These are the auxiliary results and examples in the
[weighted removal note](../connectedness-separation-study/working-notes/two-core-weighted-removal.md).

## Almost disjoint positive subsets

Split a positive target into two disjoint positive subsets, then
continue on each child. For each infinite binary sequence take a
countable positive pseudointersection down its branch, inside
the original target. At the first difference between two sequences
the chosen children are disjoint. Thus the intersection of the
two pseudointersections is contained in the union of their finite
exceptions at that stage. Since every positive set is infinite,
different sequences give different positive sets.

## Sums of fractions

Label the points of each nonempty finite block by position.
Give a point the reciprocal of the size of its block. Summing
first over positions shows that the total weight of a set is
the sum of its fractions in the blocks. The full set has
infinite weight, so the [common deletion theorem](shared-deletions.md)
applies. When every block has at least two points, take the
first position of each block and its complement. Each misses
a point of every block, and at least one has infinite weight.
Applying the common deletion theorem inside that set gives a deletion
with divergent sum that includes no whole block.

## Bounded counts

A fixed upper bound on the number of positions selected per
block is a closed condition on binary codes, being an intersection
of conditions on finite sets of coordinates. The ideal of
uniformly bounded counts is therefore Fσ.

If block sizes tend to infinity this ideal fails the P-ideal
condition. Take the sets selecting each fixed position wherever
it exists. Each takes at most one point per block. Suppose an
upper bound modulo finite differences took at most k points
per block. Only finitely many blocks meet its exceptions for
the first k + 1 positions. A later block of size at least k + 1
must contain all those positions in the proposed upper bound.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
