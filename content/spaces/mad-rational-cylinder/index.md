---
name: Rational cylinder over a Noetherian MAD space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MADRationalCylinder.nonempty}
lean:
  type: TopologyByExample.MADRationalCylinder.Space
  module: TopologyByExample.Spaces.MADRationalCylinder
forms:
  subject: the rational cylinder over a Noetherian MAD space
---
## Definition

Let $Y$ be the [Noetherian space of a maximal almost disjoint family](../noetherian-mad/index.md).
On $Y\times\mathbb Q$ declare $U$ open if $U\cap K$ is relatively open
in $K$ for each compact subset $K$ of the ordinary product. This gives a
topology since intersection with $K$ commutes with unions and finite
intersections.

## Description

The cylinder is [compactly coherent](k1-space.md) and
[nowhere locally compact](nowhere-locally-compact.md).
The copy of $Y$ at height zero obstructs
[compact generation](k2-space.md).
