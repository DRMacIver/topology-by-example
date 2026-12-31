---
name: Open orbits and dense isolated points imply discreteness
kind: implication
hypotheses: [open-orbits, dense-isolated-points]
conclusion: discrete
status: lean
lean: TopologyByExample.OpenOrbitsSpace.discrete_of_denseIsolated
---
## Statement

Every space with [open homeomorphism orbits](../properties/open-orbits.md)
and a [dense set of isolated points](../properties/dense-isolated-points.md)
is [discrete](../properties/discrete.md).

## Proof

The orbit of any point $x$ is nonempty and open, so it contains an
isolated point $h(x)$ for some homeomorphism $h$. The inverse image
of the open singleton $\{h(x)\}$ is $\{x\}$. Thus every singleton is
open. $\blacksquare$
