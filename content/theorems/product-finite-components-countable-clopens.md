---
name: 'Products with a factor having finitely many components'
kind: general
concerns:
  properties: [countably-many-clopen-sets, connected]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.prod_finite_components
---
## Statement

If $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md)
and $Y$ has only finitely many connected components, then
$X\times Y$ has countably many clopen sets.

## Proof

Choose a point of each component of $Y$. A clopen set in $X\times Y$
is determined by its horizontal sections at those points. Indeed, for
fixed $x$ the vertical section is clopen in $Y$ and therefore a union
of components. Each horizontal section is clopen in $X$, and a finite
list of such sections has only countably many possibilities. $\blacksquare$
