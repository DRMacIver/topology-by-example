---
name: Finite generation of homology from finitely many path components
kind: general
concerns:
  properties: [path-connected, finitely-generated-homology]
status: lean
lean: TopologyByExample.FiniteComponentRange.fg_of_components
---
## Statement

If $X$ has finitely many path components and each of them has
[finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ has finitely generated total homology.

## Proof

Each singular simplex lies in a single path component, as its domain is
path connected. Every face stays in that same component. The singular
chain complex of $X$ thus splits as the direct sum of those of its path
components, even when the components are not open.

Taking homology gives a direct sum in each degree. The union of finite
generating sets for the total homology of the components is finite and
generates the total homology of $X$. $\blacksquare$
