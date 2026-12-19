---
name: Asphericity of pseudonormal D-spaces without converging injections
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, ~has-nontrivial-convergent-sequence]
conclusion: aspherical
status: lean
lean: TopologyByExample.FinitePathContractions.aspherical_of_dSpace_pseudonormal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each [path component is contractible](d-space-pseudonormal-no-converging-injection-finite-pi.md).
A based map from a sphere of dimension at least two lands in the path
component of the basepoint. Its homotopy class is therefore trivial
already in that component. $\blacksquare$
