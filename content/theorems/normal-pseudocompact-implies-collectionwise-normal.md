---
name: Normal pseudocompact spaces are collectionwise normal
kind: implication
hypotheses: [normal, pseudocompact]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormal_of_normal_pseudocompact
---
## Statement

Every [normal](../properties/normal.md)
[pseudocompact](../properties/pseudocompact.md) space is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Let $(F_i)_{i\in I}$ be a discrete family of closed sets. Assign the
empty neighbourhood to each empty member and discard these indices.
There is a [locally constant map onto the remaining indices](discrete-family-closed-surjection.md)
from a closed subspace. The subspace is
[pseudocompact](pseudocompact-closed-subspaces-of-normal-spaces.md),
so the map has [finite range](pseudocompact-locally-constant-finite.md).

For each remaining $i$ take disjoint open sets $U_i,V_i$ containing
$F_i$ and the union of the other members respectively. This is possible
by normality since the family is now finite and its members are disjoint.
Then $U_i\cap\bigcap_{j\ne i}V_j$ is an open neighbourhood of $F_i$.
For distinct $i,j$ the corresponding neighbourhoods lie in $U_i$ and
$V_i$ respectively, so they are disjoint. $\blacksquare$
