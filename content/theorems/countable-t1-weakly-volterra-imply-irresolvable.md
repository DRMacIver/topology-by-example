---
name: 'Countable weakly Volterra $T_1$ spaces are irresolvable'
kind: implication
hypotheses: [t1, countable, weakly-volterra]
conclusion: ~resolvable
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.not_resolvable
---
## Statement

A [countable](../properties/countable.md)
[$T_1$](../properties/t1.md) [weakly Volterra](../properties/weakly-volterra.md)
space is [irresolvable](../properties/resolvable.md).

## Proof

Every subset is the intersection of the complements of the points
outside it. This is a countable intersection of open sets. Thus any
two dense sets are dense $G_\delta$ sets, so they meet. $\blacksquare$
