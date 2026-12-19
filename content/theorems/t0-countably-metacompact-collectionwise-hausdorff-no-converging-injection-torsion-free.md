---
name: Torsion-free fundamental groups in countably metacompact T₀ collectionwise Hausdorff spaces without converging injections
kind: implication
hypotheses: [t0, countably-metacompact, collectionwise-hausdorff, ~has-nontrivial-convergent-sequence]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.FinitePathContractions.torsionFree_of_collectionwise
---
## Statement

Every [$T_0$](../properties/t0.md)
[countably metacompact](../properties/countably-metacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) space
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each [path component is contractible](t0-countably-metacompact-collectionwise-hausdorff-no-converging-injection-finite-pi.md).
Every loop lies in the path component of its basepoint, where it is
null-homotopic. Thus every fundamental group is trivial and in particular
torsion-free. $\blacksquare$
