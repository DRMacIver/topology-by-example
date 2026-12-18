---
name: Spaces with at most three points are aspherical
kind: implication
hypotheses: [~at-least-four-points]
conclusion: aspherical
status: lean
lean: TopologyByExample.SmallHomotopy.aspherical
---
## Statement

A space with fewer than [four points](../properties/at-least-four-points.md)
is [aspherical](../properties/aspherical.md).

## Proof

All [positive homotopy groups vanish](small-spaces-positive-homotopy.md),
in particular those in degrees at least two. $\blacksquare$
