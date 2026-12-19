---
name: In a space with open orbits every isolated point is closed
kind: implication
hypotheses: [open-orbits, has-isolated-point]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.OpenOrbitsSpace.hasClosedPoint_of_isolated
---
## Statement

A space with [open homeomorphism orbits](../properties/open-orbits.md)
and an [isolated point](../properties/has-isolated-point.md)
[has a closed point](../properties/has-closed-point.md).

## Proof

Fix an isolated point $p$. Every other point in its orbit is isolated
as well, since homeomorphisms take open singletons to open singletons.
Each point outside the orbit has its own orbit as an open neighbourhood
missing $p$. Thus $X\setminus\{p\}$ is open. $\blacksquare$
