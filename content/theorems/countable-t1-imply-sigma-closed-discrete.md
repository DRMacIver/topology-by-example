---
name: "Countable $T_1$ spaces are σ-closed-discrete"
kind: implication
hypotheses: [countable, t1]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.of_countable
---
## Statement

Every [countable](../properties/countable.md) [$T_1$ space](../properties/t1.md)
is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

The singletons are closed and discrete and form a countable cover. $\blacksquare$
