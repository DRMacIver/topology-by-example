---
name: Countably compact intersections of compact sets in subparacompact T₁ spaces
kind: general
concerns: {properties: [subparacompact, t1, compact, countably-compact]}
status: lean
lean: TopologyByExample.CompactGDelta.compact_inter
---
## Statement

Let $A,B$ be [compact](../properties/compact.md) subsets of a
[subparacompact](../properties/subparacompact.md)
[$T_1$](../properties/t1.md) space $X$.
If $A\cap B$ is [countably compact](../properties/countably-compact.md),
then $A\cap B$ is compact.

## Proof

The diagonal copy $H=\{(x,x):x\in A\cap B\}$ is countably compact in
the compact set $A\times B$. Every point of $(A\times B)\setminus H$
lies off the diagonal, so it belongs to a
[$G_\delta$ set missing the diagonal](subparacompact-t1-pair-gdelta.md).
Thus $H$ is [compact](compact-gdelta-separated-subset.md).
Its first projection $A\cap B$ is compact as well. $\blacksquare$
