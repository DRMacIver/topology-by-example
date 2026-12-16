---
name: 'Sequentially discrete ordinal spaces are discrete'
kind: implication
hypotheses: [ordinal-space, sequentially-discrete]
conclusion: discrete
status: lean
lean: TopologyByExample.OrdinalTopologySpace.discrete
cross_ids:
  pi-base: [T000494]
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md) [ordinal space](../properties/ordinal-space.md) is discrete.

## Proof

If the order type exceeded $\omega$, the sequence of finite ordinals
would converge to $\omega$ without being eventually constant. Hence the
order type is finite or $\omega$, and every point is isolated. $\blacksquare$
