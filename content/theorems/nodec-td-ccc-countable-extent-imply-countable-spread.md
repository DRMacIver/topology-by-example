---
name: 'Countable spread in a $T_D$ nodec space'
kind: implication
hypotheses: [t-d, nodec, countable-chain-condition, countable-extent]
conclusion: countable-spread
status: lean
lean: TopologyByExample.Cardinals.countableSpread_of_nodec
---
## Statement

A [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md) space
with [countable extent](../properties/countable-extent.md) and the
[countable chain condition](../properties/countable-chain-condition.md)
has [countable spread](../properties/countable-spread.md).

## Proof

Let $D$ be a discrete subset. Only countably many of its points are
isolated in the ambient space, since their singletons form a pairwise
disjoint family of nonempty open sets. The remaining subset of $D$ is
discrete and [closed](nodec-td-discrete-closed.md), so it is countable
by countable extent. Hence $D$ is countable. $\blacksquare$
