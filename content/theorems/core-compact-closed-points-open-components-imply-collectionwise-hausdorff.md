---
name: Closed points in core-compact spaces with open components
kind: implication
hypotheses: [core-compact, pseudonormal, t0, strongly-zero-dimensional, open-components]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_openComponents
lean_proof: >-
  TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_openComponents
  (.inr h1) h5
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md)
space that is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md) is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Closed points have
[compact clopen neighbourhood bases](strongly-zero-dimensional-compact-clopen-bases-at-closed-points.md).
The component of each such point is its smallest clopen neighbourhood.
The [clopen criterion](clopen-bases-and-smallest-neighbourhoods.md)
now applies. $\blacksquare$
