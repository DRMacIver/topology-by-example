---
name: 'Dense images of weakly compact-bounded spaces'
kind: general
concerns:
  properties: [weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.dense_image
---
## Statement

Let $f:X\to Y$ be continuous with dense image. If $X$ is
[weakly compact-bounded](../properties/weakly-compact-bounded.md), then so is $Y$.

## Proof

A sequence of nonempty open sets in $Y$ pulls back to a sequence
of nonempty open sets in $X$. Choose a compact set meeting infinitely many terms of
this sequence of preimages. Its image is compact and meets the
corresponding open sets in $Y$. $\blacksquare$
