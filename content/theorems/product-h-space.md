---
name: A product admits an H-space structure iff both factors do
kind: transfer
operator: product
rule: iff-all
property: h-space
status: lean
lean: TopologyByExample.CWComplexes.prod_admitsHSpaceStructure_iff
---
## Statement

The [product](../operators/product.md) $X \times Y$ admits an [H-space](../properties/h-space.md) structure if and only if both $X$ and $Y$ admit H-space structures.

## Proof

Given H-space structures on $X$ and $Y$, the coordinatewise multiplication and unit homotopies define an H-space structure on $X \times Y$. Conversely, given an H-space structure on $X \times Y$ with unit $(e_X, e_Y)$, restricting the multiplication and unit homotopies to $X \times \{e_Y\}$ and projecting to $X$ yields an H-space structure on $X$, and symmetrically on $Y$. $\blacksquare$
