---
name: Countable spaces are σ-compact
kind: implication
hypotheses: [countable]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_countable
---
## Statement

Every [countable](../properties/countable.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

A countable space is the union of its singletons. They are countably many, and
each is compact, being finite. $\blacksquare$
