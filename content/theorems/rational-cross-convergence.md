---
name: Convergence properties of rational crosses
kind: transfer
operator: rational-cross
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~result.second-countable, arg1.second-countable]
  - [~result.sequential, arg1.sequential]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
status: lean
lean: TopologyByExample.RationalCross.tight
lean_proof: "⟨fun _ ↦ TopologyByExample.RationalCross.tight, fun _ ↦ TopologyByExample.RationalCross.tight_seed, fun _ ↦ TopologyByExample.RationalCross.firstCountable, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).isEmbedding.firstCountableTopology, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).isEmbedding.secondCountableTopology, fun _ ↦ (TopologyByExample.RationalCross.projection_quotient (X := X)).sequentialSpace, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).isInducing.frechetUrysohnSpace⟩"
---
## Statement

The [rational cross](../operators/rational-cross.md) over $X$ has countable tightness if and only if $X$ does.
The same equivalence holds for first countability. Both properties pass
to the product with the real line and then to subspaces. Second countability,
sequentiality and the Fréchet–Urysohn property also pass from the cross
to the closed horizontal copy of $X$ at height zero.
