---
name: 'Failure of weak Volterra gives resolvability'
kind: implication
hypotheses: [~weakly-volterra]
conclusion: resolvable
status: lean
lean: TopologyByExample.ResolvableSpace.of_not_weaklyVolterra
---
## Statement

Any space which fails to be [weakly Volterra](../properties/weakly-volterra.md) is
[resolvable](../properties/resolvable.md).

## Proof

Two dense $G_\delta$ sets with empty intersection are disjoint dense sets. $\blacksquare$
