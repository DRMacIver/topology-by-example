---
name: Closed subspaces of fully T₄ spaces are fully T₄
kind: general
status: lean
lean: TopologyByExample.fullyT4Space_of_isClosedEmbedding
concerns:
  properties: [fully-t4]
---
## Statement

A closed subspace of a [fully T₄](../properties/fully-t4.md) space is fully T₄.

## Proof

Extend an open cover of the closed subspace to ambient open sets, and add the
complement of the subspace. Take a point-star refinement of this ambient cover
and restrict its members to the subspace. At a point of the subspace, the
ambient point-star cannot lie in the added complement, since it contains the
point. It therefore lies in one of the extended cover members, and its
restriction lies in the corresponding original member. $\blacksquare$
