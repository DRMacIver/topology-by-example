---
name: Subspaces of countable-dimensional spaces
kind: general
concerns:
  properties: [countable-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.countableDimensionalSpace_of_isEmbedding
---
## Statement

Every subspace of a [countable-dimensional](../properties/countable-dimensional.md)
space is countable-dimensional.

## Proof

Write $X$ as a countable union of
[zero-dimensional](../properties/zero-dimensional.md) subspaces $Z_n$.
For $A\subseteq X$ the sets $A\cap Z_n$ cover $A$. Each is zero-dimensional,
since the traces of a clopen base for $Z_n$ form a clopen base for
$A\cap Z_n$. $\blacksquare$
