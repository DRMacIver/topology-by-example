---
name: Sequentially pseudocompact functionally Hausdorff F-spaces are finite
kind: implication
hypotheses: [f-space, functionally-hausdorff, sequentially-pseudocompact]
conclusion: finite
status: lean
lean: TopologyByExample.FSpace.finite_of_sequential
---
## Statement

Every [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
[functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) is [finite](../properties/finite.md).

## Proof

If the space were infinite, choose a countably infinite subset $A$.
For each pair of distinct points in $A$, choose a continuous function
to $[0,1]$ separating them. Together these give a continuous map into
a countable product of unit intervals which is injective on $A$. Its
image is infinite and metrizable, whereas
[every such image must be finite](sequentially-pseudocompact-f-space-metrizable-images.md).
$\blacksquare$
