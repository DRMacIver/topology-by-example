---
name: 'Isolated points and convergence in sequentially pseudocompact spaces'
kind: general
concerns:
  properties: [sequentially-pseudocompact, has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.has_nontrivial_sequence
---
## Statement

A [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
space with infinitely many isolated points
[has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose distinct isolated points $x_n$. For the open singletons $\{x_n\}$
take a subsequence eventually meeting every neighbourhood of some point
$x$. The corresponding points converge to $x$ and remain distinct. $\blacksquare$
