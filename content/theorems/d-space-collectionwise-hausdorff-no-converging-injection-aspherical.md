---
name: Asphericity of collectionwise Hausdorff D-spaces without converging injections
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, ~has-nontrivial-convergent-sequence]
conclusion: aspherical
status: lean
lean: TopologyByExample.FinitePathContractions.aspherical_of_dSpace_collectionwise
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each [path component is contractible](d-space-collectionwise-hausdorff-no-converging-injection-finite-pi.md).
A based map from a sphere of dimension at least two lands in the path
component of the basepoint. Its homotopy class is therefore trivial
already in that component. $\blacksquare$
