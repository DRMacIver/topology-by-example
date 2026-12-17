---
name: Cardinality and subspaces of decorated small fan test bouquets
kind: transfer
operator: decorated-small-fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.has-countable-dispersion-set]
  - [~result.frechet-urysohn]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.SmallFanTree.extraProfile
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.SmallFanTree.over_size X (TopologyByExample.FanDecoration.frame TopologyByExample.SmallFanTree.row) TopologyByExample.SmallFanTree.extra_size, max_eq_right h], fun h ↦ by rw [TopologyByExample.SmallFanTree.over_size X (TopologyByExample.FanDecoration.frame TopologyByExample.SmallFanTree.row) TopologyByExample.SmallFanTree.extra_size] at h; exact (le_max_left _ _).trans h, (TopologyByExample.SmallFanTree.extraProfile X).1, (TopologyByExample.SmallFanTree.extraProfile X).2.1, (TopologyByExample.SmallFanTree.extraProfile X).2.2⟩"
---
## Statement

For nonempty $X$ the [decorated small fan test bouquet](../operators/decorated-small-fan-test-bouquet.md)
has cardinality $\max(|X|,2^{\mathfrak c})$ and no countable dispersion
set. It fails the Fréchet–Urysohn property but admits a convergent
sequence which is not eventually constant.

## Proof

The [small fan test tree](../spaces/small-fan-test-tree/index.md)
embeds by inclusion in a copy, as projection back to that tree gives
a continuous left inverse. Thus a countable dispersion set would
[restrict to one on the tree](../spaces/small-fan-test-tree/has-countable-dispersion-set.md).
The [two levels of converging feet](../spaces/small-fan-test-tree/frechet-urysohn.md)
give both assertions about sequences.

The bouquet contains the label space and a tree of
[cardinality $2^{\mathfrak c}$](../spaces/small-fan-test-tree/cardinality-2-to-c.md).
Each label contributes at most that many points, even with an
additional punctured fan. $\blacksquare$
