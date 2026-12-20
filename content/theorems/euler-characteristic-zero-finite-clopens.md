---
name: Vanishing Euler characteristic gives finitely many clopen sets
kind: general
concerns: {properties: [euler-characteristic-zero]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteClopens_of_euler
---
## Statement

Every space with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
has only finitely many [clopen subsets](../glossary/clopen-set.md).

## Proof

There are [only finitely many path components](euler-characteristic-zero-finitely-many-path-components.md).
Each connected component is a union of path components, so the connected
components are also finite in number. This gives
[finitely many clopen sets](finite-components-finite-clopens.md). $\blacksquare$
