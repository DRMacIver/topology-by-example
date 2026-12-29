---
name: Closed points in weakly locally compact spaces with open components
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, t0, strongly-zero-dimensional, open-components]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_openComponents
lean_proof: >-
  TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_openComponents
  (.inl h1) h5
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md)
space that is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md) is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

The [compact clopen bases at closed points](strongly-zero-dimensional-compact-clopen-bases-at-closed-points.md)
separate distinct closed points by clopen sets. Consequently each
component contains at most one closed point. The components of the
points of a closed discrete subset are therefore
[pairwise disjoint open neighbourhoods](clopen-bases-and-smallest-neighbourhoods.md).
$\blacksquare$
