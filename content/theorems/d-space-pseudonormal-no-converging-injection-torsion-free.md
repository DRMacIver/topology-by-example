---
name: Torsion-free fundamental groups in pseudonormal D-spaces without converging injections
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, ~has-nontrivial-convergent-sequence]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.FinitePathContractions.torsionFree_of_dSpace_pseudonormal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each [path component is contractible](d-space-pseudonormal-no-converging-injection-finite-pi.md).
Every loop lies in the path component of its basepoint, where it is
null-homotopic. Thus every fundamental group is trivial and in particular
torsion-free. $\blacksquare$
