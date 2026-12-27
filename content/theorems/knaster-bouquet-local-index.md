---
name: 'Local covering conditions and the size of the bouquet index'
kind: transfer
operator: knaster-bouquet
clauses:
  - [~result.locally-lindelof, arg1.countable]
  - [~result.locally-ccc, arg1.countable]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.local_obstructions
lean_proof: >-
  ⟨fun h ↦ Classical.byContradiction fun hn ↦
    by have := not_countable_iff.mp hn
       exact (TopologyByExample.KnasterDowkerBouquet.local_obstructions (D := X)).1 h,
  fun h ↦ Classical.byContradiction fun hn ↦
    by have := not_countable_iff.mp hn
       exact (TopologyByExample.KnasterDowkerBouquet.local_obstructions (D := X)).2 h⟩
---
## Statement

If the [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over
$X$ is [locally Lindelöf](../properties/locally-lindelof.md) or
[locally ccc](../properties/locally-ccc.md), then $X$ is
[countable](../properties/countable.md).

## Proof

An uncountable index precludes both conditions
[at the apex](knaster-bouquet-local-obstructions.md). $\blacksquare$
