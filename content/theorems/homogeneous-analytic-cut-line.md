---
name: Homogeneous regular analytic spaces with a cut point
kind: general
concerns:
  properties: [homogeneous, has-cut-point, regular, t1, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.analytic_line
---
## Statement

Suppose a regular $T_1$ [homogeneous space](../properties/homogeneous.md)
is a continuous image of a [Polish space](../properties/polish.md).
If it has a [cut point](../properties/has-cut-point.md) then it is
homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

A continuous image of a Polish space is separable. The whole space is
connected and nontrivial since it has a cut point. Thus the surjection
itself supplies the [required connected image](homogeneous-cut-polish-image.md). $\blacksquare$
