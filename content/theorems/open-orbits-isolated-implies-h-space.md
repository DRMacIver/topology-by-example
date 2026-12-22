---
name: Open orbits and an isolated point give an H-space structure
kind: implication
hypotheses: [open-orbits, has-isolated-point]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_openOrbits_isolated
---
## Statement

A space with [open homeomorphism orbits](../properties/open-orbits.md)
and an [isolated point](../properties/has-isolated-point.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

An isolated point $e$ is
[closed because the orbits are open](open-orbits-isolated-implies-closed-point.md).

Define $\mu(x,y)=y$ if $x=e$ and $\mu(x,y)=x$ otherwise.
On the two clopen pieces $\{e\}\times X$ and $(X\setminus\{e\})\times X$
this is a coordinate projection, so it is continuous. The point $e$
is a two-sided unit. $\blacksquare$
