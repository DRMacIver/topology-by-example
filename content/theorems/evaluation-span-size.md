---
name: Finite combinations in the evaluation span
kind: transfer
operator: evaluation-span
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
status: lean
lean: TopologyByExample.EvaluationSpan.covered
lean_proof: "⟨fun _ ↦ TopologyByExample.EvaluationSpan.separable, fun _ ↦ TopologyByExample.EvaluationSpan.sigmaCompact, TopologyByExample.EvaluationSpan.card_le⟩"
---
## Statement

The [evaluation span](../operators/evaluation-span.md) preserves separability, σ-compactness and the cardinal
bound $|X|\leq\mathfrak c$.

## Proof

For each $n$, sending the $n$ coefficient-point pairs to their linear
combination of evaluations defines a continuous map from
$(\mathbb R\times X)^n$ into the span. Continuity follows coordinate
by coordinate. These images cover the span, and each property passes
to the indicated finite powers, continuous images and countable unions.
$\blacksquare$
