---
name: "Real topological vector spaces of dimension at least two have no cut point"
kind: general
concerns:
  properties: [has-cut-point]
status: lean
lean: TopologyByExample.CutMore.vector
---
## Statement

A real topological vector space of dimension at least two has no cut point.

## Proof

Translate the puncture to the origin. Two remaining points can
be joined by a segment unless they lie on opposite rays. In that case
choose a third point off their line and use the two segments through it.
These segments avoid the origin, and their affine parametrizations
are continuous. $\blacksquare$
