---
name: Cardinality of rational crosses
kind: transfer
operator: rational-cross
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.RationalCross.card
lean_proof: "⟨TopologyByExample.RationalCross.card, fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).injective).trans h⟩"
---
## Statement

The [rational cross](../operators/rational-cross.md) over a nonempty space $X$ has cardinality continuum
if and only if $X$ has cardinality at most continuum. It contains copies
of $X$ and the real line and lies in their product.
