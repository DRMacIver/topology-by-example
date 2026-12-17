---
name: Covering and countability properties of tilted Knaster–Kuratowski bouquets
kind: transfer
operator: tilted-knaster-bouquet
clauses:
  - [~arg1.paracompact, ~arg1.t2, result.paracompact]
  - [~arg1.first-countable, result.first-countable]
  - [~result.lindelof, arg1.lindelof]
  - [~result.countable-chain-condition, arg1.countable]
status: lean
lean: TopologyByExample.TiltedKnasterBouquet.paracompactSpace
lean_proof: "⟨fun _ _ ↦ TopologyByExample.TiltedKnasterBouquet.paracompactSpace, fun _ ↦ inferInstance, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.TiltedKnasterBouquet.not_lindelofSpace_of_not hn h, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.TiltedKnasterBouquet.not_ccc_of_uncountable hn h⟩"
---
## Statement

The [tilted Knaster–Kuratowski bouquet](../operators/tilted-knaster-bouquet.md) over a
[paracompact](../properties/paracompact.md) [Hausdorff](../properties/t2.md) space is paracompact,
and over a [first-countable](../properties/first-countable.md) space is first countable. If the
bouquet is [Lindelöf](../properties/lindelof.md), so is its base; if it satisfies the
[countable chain condition](../properties/countable-chain-condition.md), its base is
[countable](../properties/countable.md).

## Proof

First countability is inherited from the product $B_K(X) \times \mathbb{R}$, and the Lindelöf
property passes to the closed embedded base. The open petals over distinct points of $X$ are
pairwise disjoint nonempty open sets, so the countable chain condition forces $X$ to be countable.

For paracompactness, cover the apex by one member of the open cover, pull back a locally finite
refinement of base collars of radius at most $d(p, b)/3$ from $X$, and cover the open petals by
copies of a countable basis of subsets of the tilted inner petal bounded away from both endpoints.
This produces a $\sigma$-locally finite open refinement of the cover, so Michael's criterion
gives paracompactness. $\blacksquare$
