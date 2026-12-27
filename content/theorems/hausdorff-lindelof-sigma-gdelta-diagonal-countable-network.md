---
name: A countable network from a $G_\delta$-diagonal in a Hausdorff Lindelöf Σ-space
kind: implication
hypotheses: [t2, lindelof-sigma, gdelta-diagonal]
conclusion: countable-network
status: lean
lean: TopologyByExample.LindelofSigma.network_of_diagonal
---
## Statement

A [Hausdorff](../properties/t2.md) [Lindelöf Σ-space](../properties/lindelof-sigma.md)
with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) has a
[countable network](../properties/countable-network.md).

## Proof

The square is [a Lindelöf Σ-space](product-lindelof-sigma.md)
and therefore [Lindelöf](lindelof-sigma-implies-lindelof.md).
The complement of the diagonal is a countable union of closed subsets
of the square, so it too is Lindelöf. Cover it by open rectangles
$U\times V$ with $U\cap V=\emptyset$, using Hausdorffness.
Take a countable subcover. Its first factors separate points by closures,
since $V$ misses $\overline U$. The
[separating family criterion](lindelof-sigma-separating-family.md)
gives a network, countable because a countable family has only countably
many finite subfamilies. $\blacksquare$
