---
name: "A T₀ space with a countable topology is countable"
kind: implication
hypotheses: [countably-many-open-sets, t0]
conclusion: countable
status: lean
lean: TopologyByExample.CountablyManyOpenSets.countable
---
## Statement

A [T₀ space](../properties/t0.md) with [countably many open sets](../properties/countably-many-open-sets.md)
is [countable](../properties/countable.md).

## Proof

The map $x\mapsto X\setminus\overline{\{x\}}$ takes values in the
topology. If $x$ and $y$ are distinct, an open set containing just one
of them witnesses that their closures are distinct. The map is injective. $\blacksquare$
