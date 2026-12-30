---
name: 'Compact sets are countable in spaces with a $G_\delta$ diagonal and no Cantor set'
kind: implication
hypotheses: [gdelta-diagonal, ~contains-cantor-set]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.GDeltaSpace.compactSetsCountable_of_no_cantor
---
## Statement

If a space has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
and [contains no Cantor set](../properties/contains-cantor-set.md), then
[all its compact subsets are countable](../properties/compact-sets-countable.md).

## Proof

Suppose $K$ is an uncountable compact subspace. Work throughout in
$K$, which inherits the diagonal condition. Choose
[closed sets $D_0,D_1,\ldots$ separating ordered pairs](lindelof-diagonal-closed-separation.md):
for distinct $x,y\in K$ some $D_n$ contains $x$ and misses $y$. Each $D_n$ is compact, so it is a
[$G_\delta$ in $K$](lindelof-gdelta-diagonal-compact-subsets.md).
Thus its complement is a countable union of closed sets.

For an uncountable closed set $F$, consider the two parts
$F\cap D_n$ and $F\setminus D_n$. Each uncountable part contains
an uncountable closed set. Moreover, for some $n$ *both* parts are
uncountable. Otherwise remove the countable part for each $n$.
Two distinct points remain and belong to exactly the same $D_n$,
contradicting separation.

Starting with $K$, build a binary tree of uncountable closed sets.
At depth $n$, first shrink each set to an uncountable closed subset
lying entirely in $D_n$ or entirely outside it. Then use the preceding
paragraph to choose two disjoint uncountable closed subsets of this
smaller set as its children.

Along a branch the intersection is nonempty by compactness. It is a
singleton since membership in every $D_n$ has been decided. Sending
each binary sequence to this point gives an injection
$f\colon\{0,1\}^{\mathbb N}\to K$.

Each open neighbourhood of a branch point contains some set on its
branch. Otherwise the nested closed sets on the branch would meet
the closed complement in a common point. This proves continuity of
$f$. Conversely, for any finite initial segment of a branch, remove
the finitely many closed siblings passed along the way. The remaining
open set meets the image precisely in the points whose branches start
with that segment. This proves continuity of the inverse on the image.
Hence $K$ contains a Cantor set. $\blacksquare$
