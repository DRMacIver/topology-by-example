---
name: 'Countable spread and tightness give hereditary separability in nodec spaces'
kind: implication
hypotheses: [countable-tightness, countable-spread, nodec]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.NodecDensity.hereditary_separable
---
## Statement

A [nodec](../properties/nodec.md) space of
[countable spread](../properties/countable-spread.md)
and [countable tightness](../properties/countable-tightness.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Apply the [hereditary density formula](nodec-hereditary-density.md)
with both invariants countable. $\blacksquare$
