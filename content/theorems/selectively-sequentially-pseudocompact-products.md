---
name: 'Arbitrary products of selectively sequentially pseudocompact spaces'
kind: general
concerns:
  properties: [selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.pi
---
## Statement

Every product of [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
spaces is selectively sequentially pseudocompact.

## Proof

Given a sequence of nonempty open sets in $\prod_{i\in I}X_i$, choose a
nonempty basic box inside each. Only countably many coordinates are ever
restricted. List them and treat one at a time, beginning with the full
sequence. At coordinate $i$ apply selective sequential pseudocompactness in $X_i$
to the coordinate sets. Choose points in the $i$th coordinate sets
along the current subsequence and pass to a further subsequence along which
these points converge to some $x_i$. Extend the coordinate choices to all
indices, choosing arbitrarily in the omitted coordinate sets.

For an infinite list, take the $n$th term of the $n$th thinned sequence.
The resulting indices increase strictly and eventually lie in every one of
the earlier subsequences. For a finite list simply use the last subsequence,
or the original sequence if the list is empty.

On unrestricted coordinates make constant choices. The chosen coordinate
values together form a point of each box. Along the diagonal these points
converge in every coordinate, hence in the product. $\blacksquare$
