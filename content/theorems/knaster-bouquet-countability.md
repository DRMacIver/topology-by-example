---
name: 'First countability and tightness in Knaster–Kuratowski bouquets'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.first
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterDowkerBouquet.first, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.MediumCluster10.knasterBouquet_not_countablyTightSpace hn h⟩"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a first-countable space is first countable.
If the bouquet has countable tightness, so does its base.

## Proof

Use a countable base at each point of the base space and positive
rational radii for the collars and apex balls. Each open petal is
metrizable. Countable tightness passes to the embedded base by
taking closures relative to the subspace. $\blacksquare$
