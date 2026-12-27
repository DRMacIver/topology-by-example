---
name: "Weakly Volterra Q-spaces are irresolvable"
kind: implication
hypotheses: [every-subset-gdelta, weakly-volterra]
conclusion: ~resolvable
status: lean
lean: TopologyByExample.EverySubsetGDelta.not_resolvable
---
## Statement

No [weakly Volterra](../properties/weakly-volterra.md)
[Q-space](../properties/every-subset-gdelta.md)
is [resolvable](../properties/resolvable.md).

## Proof

Two disjoint dense sets would be disjoint dense $G_\delta$ sets,
contradicting the weak Volterra property. $\blacksquare$
