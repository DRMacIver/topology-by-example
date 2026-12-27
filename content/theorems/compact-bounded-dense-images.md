---
name: 'Dense images of compact-bounded spaces'
kind: general
concerns:
  properties: [compact-bounded]
status: lean
lean: TopologyByExample.CompactBoundedSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[compact-bounded](../properties/compact-bounded.md), then so is $Y$.

## Proof

A sequence of nonempty open sets in $Y$ pulls back to a sequence
of nonempty open sets in $X$. Choose a compact set meeting every term of
this sequence of preimages. Its image is compact and meets the
corresponding open sets in $Y$. $\blacksquare$
