---
name: Size and subspaces of decorated fan test bouquets
kind: transfer
operator: decorated-fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.cardinality-at-most-2-to-c]
  - [~result.has-countable-dispersion-set]
  - [~result.frechet-urysohn]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.LiphamBouquet.extraProfile
lean_proof: "⟨(TopologyByExample.LiphamBouquet.extraProfile X).1, (TopologyByExample.LiphamBouquet.extraProfile X).2.1, (TopologyByExample.LiphamBouquet.extraProfile X).2.2.1, (TopologyByExample.LiphamBouquet.extraProfile X).2.2.2⟩"
---
## Statement

For nonempty $X$ the [decorated fan test bouquet](../operators/decorated-fan-test-bouquet.md) has more than $2^{\mathfrak c}$ points,
has no countable dispersion set and fails the Fréchet–Urysohn property.
It has a convergent sequence that is not eventually constant.

## Proof

The [fan test tree](../spaces/fan-test-tree/index.md) embeds by inclusion
in any one copy. Projection onto that copy, folding back the extra fan
if present, gives a continuous left inverse. Thus the tree's
[cardinality](../spaces/fan-test-tree/cardinality-at-most-2-to-c.md)
is a lower bound, any countable dispersion set would restrict to one
on the tree, and the Fréchet–Urysohn property would pass to the tree.
The feet of a test at the centre give the required sequence. $\blacksquare$
