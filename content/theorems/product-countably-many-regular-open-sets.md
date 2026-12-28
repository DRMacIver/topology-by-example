---
name: "Finite products and the regular open algebra"
kind: transfer
operator: product
rule: iff-all
property: countably-many-regular-open-sets
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CountablyManyRegularOpenSets.prod
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.prod_iff
---
## Statement

If $X$ and $Y$ each have [countably many regular open sets](../properties/countably-many-regular-open-sets.md),
so does $X\times Y$. The converse holds when the product is nonempty.

## Proof

Take [finite covers by irreducible components](finite-regular-open-algebra.md)
in the two factors. The rectangles formed from these covers are
irreducible. Indeed, two relatively open nonempty subsets of a rectangle
contain nonempty relatively open boxes, and those boxes meet by
irreducibility in each coordinate. Thus a disjoint family of nonempty
open sets has at most one member meeting each rectangle. Conversely,
the two projections from a nonempty product are continuous surjections
and pull back disjoint families of nonempty open sets to such families. $\blacksquare$
