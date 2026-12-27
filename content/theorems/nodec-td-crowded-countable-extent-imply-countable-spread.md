---
name: 'Countable extent gives countable spread in crowded $T_D$ nodec spaces'
kind: implication
hypotheses: [t-d, nodec, ~has-isolated-point, countable-extent]
conclusion: countable-spread
status: lean
lean: TopologyByExample.Cardinals.countableSpread_of_nodec_no_isolated
---
## Statement

A [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md) space
with no [isolated points](../properties/has-isolated-point.md) and
[countable extent](../properties/countable-extent.md) has
[countable spread](../properties/countable-spread.md).

## Proof

Every discrete subset is [closed](nodec-td-discrete-closed.md),
as all its points are nonisolated in the ambient space. Countable
extent therefore makes every discrete subset countable. $\blacksquare$
