---
name: "Countable spaces are σ-discrete"
kind: implication
hypotheses: [countable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.of_countable
---
## Statement

Every [countable](../properties/countable.md) space
is [σ-discrete](../properties/sigma-discrete.md).

## Proof

The singletons form a countable cover by discrete subspaces. $\blacksquare$
