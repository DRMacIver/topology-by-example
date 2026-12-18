---
name: Category and convergence properties of decorated bridge bouquets
kind: transfer
operator: decorated-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [result.second-category]
  - [~result.lindelof]
  - [~result.countable-tightness]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.LiphamBouquet.richTight
lean_proof: "⟨TopologyByExample.FanDecoration.second TopologyByExample.LiphamBouquet.chosen X, TopologyByExample.LiphamBouquet.not_lindelof (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen) X, TopologyByExample.LiphamBouquet.richTight X, TopologyByExample.LiphamBouquet.richSD X⟩"
---
## Statement

For nonempty $X$ the [decorated bridge bouquet](../operators/decorated-bridge-bouquet.md)
is of second category, is not Lindelöf, fails countable tightness
and admits a convergent sequence that is not eventually constant.

## Proof

In any one copy the fresh fan minus its marks is open in the bouquet.
It is a nonempty open subspace of the Baire punctured fan, so the
bouquet is of second category. Projection onto the enlarged tree rules
out Lindelöfness because the apexes form an uncountable closed discrete
set. The original tree embeds and witnesses both assertions about
[tightness](../spaces/uniform-bridge-tree/countable-tightness.md) and
[sequences](../spaces/uniform-bridge-tree/sequentially-discrete.md). $\blacksquare$
