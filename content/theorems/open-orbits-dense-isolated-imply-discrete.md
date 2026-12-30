---
name: Open orbits and dense isolated points imply discreteness
kind: implication
hypotheses: [open-orbits, dense-isolated-points]
conclusion: discrete
status: lean
lean: TopologyByExample.OpenOrbitsSpace.discrete
---
## Statement

If a space has [open homeomorphism orbits](../properties/open-orbits.md)
and [dense isolated points](../properties/dense-isolated-points.md), it is
[discrete](../properties/discrete.md).

## Proof

The orbit of any $x$ is a nonempty open set, so some homeomorphism
sends $x$ to an isolated point. Its inverse shows that $x$ is isolated. $\blacksquare$
