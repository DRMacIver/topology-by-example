---
name: 'Collectionwise Hausdorff T₀ nodec spaces are T₁⁄₂'
kind: implication
hypotheses: [t0, collectionwise-hausdorff, nodec]
conclusion: t-half
status: lean
lean: TopologyByExample.NodecDensity.cwh_half
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
$T_0$ [nodec](../properties/nodec.md) space satisfies
[$T_{1/2}$](../properties/t-half.md).

## Proof

Two distinct closed points form a closed discrete subspace.
Collectionwise Hausdorffness separates them by disjoint open sets.
Each nonclosed point therefore has an
[open indistinguishability class](nodec-nonclosed-classes.md), which
is a singleton by the $T_0$ hypothesis. $\blacksquare$
