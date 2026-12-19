---
name: Paracompact locally Hausdorff spaces with open orbits are Hausdorff
kind: implication
hypotheses: [open-orbits, paracompact, locally-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.OrbitRefinements.t2_of_paracompact
---
## Statement

A [paracompact](../properties/paracompact.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [Hausdorff](../properties/t2.md).

## Proof

A locally finite open refinement of the cover by open Hausdorff subspaces
has [locally constant membership somewhere in each orbit](open-orbits-paracompact-refinement.md).
Thus [Hausdorff neighbourhoods suffice](orbit-refinement-hausdorff.md). $\blacksquare$
