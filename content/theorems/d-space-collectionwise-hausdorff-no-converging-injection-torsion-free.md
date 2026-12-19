---
name: Torsion-free fundamental groups in collectionwise Hausdorff D-spaces without converging injections
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, ~has-nontrivial-convergent-sequence]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.FinitePathContractions.torsionFree_of_dSpace_collectionwise
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each [path component is contractible](d-space-collectionwise-hausdorff-no-converging-injection-finite-pi.md).
Every loop lies in the path component of its basepoint, where it is
null-homotopic. Thus every fundamental group is trivial and in particular
torsion-free. $\blacksquare$
