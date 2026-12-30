---
name: 'Countably tight nodec spaces with the countable chain condition are separable'
kind: implication
hypotheses: [nodec, countable-chain-condition, countable-tightness]
conclusion: separable
status: lean
lean: TopologyByExample.NodecDensity.separable
---
## Statement

Every [nodec](../properties/nodec.md) space of
[countable tightness](../properties/countable-tightness.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
is [separable](../properties/separable.md).

## Proof

In the [density bound](nodec-density-bound.md), cellularity and
tightness are both countable. $\blacksquare$
