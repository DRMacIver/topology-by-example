---
name: Locally 1-Euclidean
role: secondary
counted: false
cross_ids:
  pi-base: P000155
lean: TopologyByExample.LocalModels.Charts X ℝ
lean_invariant: TopologyByExample.LocalModels.charts_iff
forms:
  adjective: locally 1-Euclidean
  predicate: is locally 1-Euclidean
  negation: is not locally 1-Euclidean
  plural: are locally 1-Euclidean
  plural_negation: are not locally 1-Euclidean
---
## Definition

A space is **locally $1$-Euclidean** if every point has an open
neighbourhood homeomorphic to an open subset of $\mathbb R$.
One can shrink the image to an open interval about the chosen point,
so the neighbourhood may be taken homeomorphic to the whole line.

## Motivation

This is the one-dimensional case of being [locally $n$-Euclidean](../theorems/locally-one-euclidean-implies-locally-n-euclidean.md): every point has a neighbourhood like the real line. The [real line](../spaces/real-line/index.md) and the [circle](../spaces/circle/index.md) are the familiar examples. The [long line](../spaces/long-line/index.md) and the [line with two origins](../spaces/line-two-origins/index.md) are less familiar ones, which are not metrizable. Every such space is [locally orderable](../theorems/locally-one-euclidean-implies-locally-orderable.md).
