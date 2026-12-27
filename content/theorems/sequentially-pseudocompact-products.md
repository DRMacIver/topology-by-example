---
name: 'Arbitrary products of sequentially pseudocompact spaces'
kind: general
concerns:
  properties: [sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.pi
---
## Statement

Every product of [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
spaces is sequentially pseudocompact.

## Proof

Given a sequence of nonempty open sets in $\prod_{i\in I}X_i$, choose a
nonempty basic box inside each. Only countably many coordinates are ever
restricted. List them and treat one at a time, beginning with the full
sequence. At coordinate $i$ apply sequential pseudocompactness in $X_i$
to the coordinate sets. Retain a point $x_i\in X_i$ and thin the
current subsequence so that each neighbourhood of $x_i$ eventually meets the
$i$th coordinate sets.

For an infinite list, take the $n$th term of the $n$th thinned sequence.
The resulting indices increase strictly and eventually lie in every one of
the earlier subsequences. For a finite list simply use the last subsequence,
or the original sequence if the list is empty.

Choose $x_i$ arbitrarily in every unrestricted coordinate. For a basic
neighbourhood of $x=(x_i)$, the finitely many coordinate requirements all
meet the corresponding coordinate sets eventually along the diagonal.
Thus the neighbourhood eventually meets the chosen boxes and hence the
original open sets. $\blacksquare$
