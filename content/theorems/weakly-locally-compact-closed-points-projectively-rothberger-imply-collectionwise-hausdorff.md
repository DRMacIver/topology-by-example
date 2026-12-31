---
name: Weakly locally compact projectively Rothberger F-spaces and collectionwise Hausdorffness
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, t0, f-space, projectively-rothberger]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_projectivelyRothberger
lean_proof: >-
  TopologyByExample.PseudonormalSpace.collectionwiseHausdorff_of_projectivelyRothberger
  (.inl h1) h5
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md)
[F-space](../properties/f-space.md) that is
[projectively Rothberger](../properties/projectively-rothberger.md)
is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Every closed point has a
[compact clopen neighbourhood base](strongly-zero-dimensional-compact-clopen-bases-at-closed-points.md)
since the space is
[strongly zero-dimensional](projectively-rothberger-implies-strongly-zero-dimensional.md).
One compact clopen neighbourhood already supplies a
[smallest clopen neighbourhood](projectively-rothberger-f-space-compact-clopen-pieces.md).
The [clopen criterion](clopen-bases-and-smallest-neighbourhoods.md)
gives the conclusion. $\blacksquare$
