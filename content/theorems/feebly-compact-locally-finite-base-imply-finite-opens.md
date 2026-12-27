---
name: 'A locally finite base on a feebly compact space is finite'
kind: implication
hypotheses: [feebly-compact, locally-finite-base]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.FeeblyCompactSpace.finite_opens
---
## Statement

A [feebly compact](../properties/feebly-compact.md) space with a
[locally finite base](../properties/locally-finite-base.md) has
[only finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Only [finitely many members](feebly-compact-locally-finite.md) of the
base are nonempty. Their unions give all the open sets. $\blacksquare$
