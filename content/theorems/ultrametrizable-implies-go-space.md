---
name: 'Ultrametrizable spaces are GO-spaces'
kind: implication
hypotheses: [ultrametrizable]
conclusion: go-space
status: lean
lean: TopologyByExample.UltrametrizableSpace.generalizedOrdered
---
## Statement

Every [ultrametrizable](../properties/ultrametrizable.md) space is a
[GO-space](../properties/go-space.md).

## Proof

Fix a compatible ultrametric on $X$, and let $B_n(x)$ be the open ball
of radius $1/(n+1)$ about $x$. Balls of a fixed radius are equal
or disjoint by the strong triangle inequality. Thus these balls give
successively finer partitions of $X$.

Choose a linear order on the set of balls and order the points
lexicographically by their sequences $(B_n(x))_{n\ge0}$. Distinct
points give distinct sequences, since the radii tend to zero.
The points of $B_n(x)$ are exactly those whose sequences agree with
that of $x$ through coordinate $n$. Such a set is convex, since a
sequence differing at an earlier coordinate or at $n$ lies entirely
to one side of this set in the lexicographic order. Hence every point
has a basis of convex neighbourhoods. $\blacksquare$
