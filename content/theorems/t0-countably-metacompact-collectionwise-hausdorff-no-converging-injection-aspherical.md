---
name: Asphericity of countably metacompact T₀ collectionwise Hausdorff spaces without converging injections
kind: implication
hypotheses: [t0, countably-metacompact, collectionwise-hausdorff, ~has-nontrivial-convergent-sequence]
conclusion: aspherical
status: lean
lean: TopologyByExample.FinitePathContractions.aspherical_of_collectionwise
---
## Statement

Every [$T_0$](../properties/t0.md)
[countably metacompact](../properties/countably-metacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) space
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each [path component is contractible](t0-countably-metacompact-collectionwise-hausdorff-no-converging-injection-finite-pi.md).
A based map from a sphere of dimension at least two lands in the path
component of the basepoint. Its homotopy class is therefore trivial
already in that component. $\blacksquare$
