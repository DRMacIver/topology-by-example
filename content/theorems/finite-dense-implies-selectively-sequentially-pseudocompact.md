---
name: 'Constant subsequences from a finite dense set'
kind: general
concerns:
  properties: [selectively-sequentially-pseudocompact]
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.of_finite_dense
---
## Statement

A space with a finite dense subset is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Choose a point of the finite dense set in each given nonempty open set.
Some point is chosen infinitely often. The resulting constant subsequence
converges. $\blacksquare$
