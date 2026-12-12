---
name: Hyperconnected spaces with an isolated point are Baire
kind: implication
hypotheses: [hyperconnected, has-isolated-point]
conclusion: baire
status: lean
lean: TopologyByExample.SpecializationContractions.hyperconnected_isolated_baire
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space with an
[isolated point](../properties/has-isolated-point.md) is
[Baire](../properties/baire.md).

## Proof

An isolated point $p$ belongs to every dense set. By hyperconnectedness
its open singleton is dense. Thus any countable intersection of dense
open sets contains $p$ and is dense. $\blacksquare$
