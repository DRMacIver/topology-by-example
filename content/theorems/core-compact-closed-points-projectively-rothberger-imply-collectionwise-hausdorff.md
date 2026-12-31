---
name: Core-compact projectively Rothberger F-spaces and collectionwise Hausdorffness
kind: implication
hypotheses: [core-compact, pseudonormal, t0, f-space, projectively-rothberger]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_projectivelyRothberger
lean_proof: >-
  TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_projectivelyRothberger
  (.inr h1) h5
---
## Statement

A [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md)
[F-space](../properties/f-space.md) that is
[projectively Rothberger](../properties/projectively-rothberger.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Projective Rothbergerness gives
[strong zero-dimensionality](projectively-rothberger-implies-strongly-zero-dimensional.md),
so every closed point has a
[compact clopen neighbourhood base](strongly-zero-dimensional-compact-clopen-bases-at-closed-points.md).
Each of these neighbourhoods has a
[finite clopen algebra](projectively-rothberger-f-space-compact-clopen-pieces.md).
Intersecting the clopen neighbourhoods of the point in just one such
piece therefore gives its smallest clopen neighbourhood. Apply the
[clopen criterion](clopen-bases-and-smallest-neighbourhoods.md).
$\blacksquare$
