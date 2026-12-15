---
name: Totally path disconnected spaces with open path components are discrete
kind: implication
hypotheses: [totally-path-disconnected, open-path-components]
conclusion: discrete
status: lean
lean: TopologyByExample.SatX2.discreteTopology_of_openPathComponents
---
## Statement

A [totally path disconnected](../properties/totally-path-disconnected.md) space in which every point has a path connected neighbourhood (that is, a space with [open path components](../properties/open-path-components.md)) is [discrete](../properties/discrete.md).

## Proof

Two points of a path connected set are joined by a path, and in a totally path disconnected space points joined by a path are equal. So a path connected set has at most one point. A path connected neighbourhood of a point $x$ therefore equals $\{x\}$, and so every singleton is a neighbourhood of its point, hence open. $\blacksquare$
