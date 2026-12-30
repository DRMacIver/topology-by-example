---
name: Weakly Volterra CW-complexes are of second category
kind: implication
hypotheses: [cw-complex, weakly-volterra]
conclusion: second-category
status: lean
lean: TopologyByExample.CWComplexes.cw_secondCategory_of_weaklyVolterra
---
## Statement

Every [weakly Volterra](../properties/weakly-volterra.md)
[CW-complex](../properties/cw-complex.md) is of
[second category](../properties/second-category.md).

## Proof

The [two dense $G_\delta$ sets](cw-dense-gdelta-cell-interiors.md)
whose intersection is the union of the ambient interiors of the open
cells have a common point. Some open cell thus has nonempty interior
in the complex. This interior is also open in the corresponding
compact Hausdorff closed cell, so is Baire. A meagre space cannot
have a nonempty open Baire subspace. $\blacksquare$
