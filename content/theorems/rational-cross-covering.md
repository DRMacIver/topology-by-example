---
name: Countable covers of rational crosses
kind: transfer
operator: rational-cross
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.separable, ~arg1.lindelof, result.lindelof]
  - [~arg1.separable, ~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.separable, ~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
  - [~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.RationalCross.sigmaCompact
lean_proof: "⟨fun _ ↦ TopologyByExample.RationalCross.separable, fun _ _ ↦ TopologyByExample.RationalCross.lindelof, fun _ _ ↦ TopologyByExample.RationalCross.sigmaCompact, fun _ _ ↦ TopologyByExample.RationalCross.hereditarilyLindelof, fun _ ↦ (TopologyByExample.RationalCross.isClosedEmbedding_horizontal (X := X) 0).sigmaCompactSpace⟩"
---
## Statement

For separable $X$ the [rational cross](../operators/rational-cross.md) over $X$ is separable and preserves
σ-compactness, Lindelöfness and hereditary Lindelöfness. Indeed it is covered by countably
many copies of $X$ and countably many real lines. Conversely σ-compactness
passes from the cross to the closed horizontal section at height zero
for any $X$.
