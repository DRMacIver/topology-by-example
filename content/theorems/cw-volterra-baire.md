---
name: Volterra CW-complexes are Baire
kind: implication
hypotheses: [cw-complex, volterra]
conclusion: baire
status: lean
lean: TopologyByExample.CWComplexes.cw_baire_of_volterra
---
## Statement

Every [Volterra](../properties/volterra.md)
[CW-complex](../properties/cw-complex.md) is [Baire](../properties/baire.md).

## Proof

The union of the ambient interiors of the open cells is
[the intersection of two dense $G_\delta$ sets](cw-dense-gdelta-cell-interiors.md).
It is therefore dense. At each of its points the corresponding closed
cell is a compact neighbourhood. This
[dense set of points with compact neighbourhoods](cw-category-compact-neighbourhoods.md)
makes the complex Baire. $\blacksquare$
