---
name: 'Local finiteness in door spaces failing T₁'
kind: implication
hypotheses: [door, ~discrete, ~almost-discrete, ~t1]
conclusion: locally-finite
status: lean
lean: TopologyByExample.DoorSpace.locallyFinite
---
## Statement

Every [door space](../properties/door.md) with at least two nonisolated points that fails [$T_1$](../properties/t1.md)
is [locally finite](../properties/locally-finite.md).

## Proof

By the [principal ultrafilter description](door-principal-presentation.md)
there is a point $p$ such that $\{x,p\}$ is an open neighbourhood of
$x$ for every $x\in X$. $\blacksquare$
