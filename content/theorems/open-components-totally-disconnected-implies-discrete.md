---
name: A space that has open components and is totally disconnected is discrete
kind: implication
hypotheses:
- open-components
- totally-disconnected
conclusion: discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is discrete](../properties/discrete.md).

## Proof

The component of each $x\in X$ is connected, so it contains only $x$.
Thus every singleton is open. Every subset of $X$ is a union of these
singletons and is therefore open. $\blacksquare$
