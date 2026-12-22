---
name: Compact spaces in their evaluation spans
kind: transfer
operator: evaluation-span
clauses:
  - [~arg1.compact, ~arg1.functionally-hausdorff, ~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.compact, ~arg1.functionally-hausdorff, ~result.completely-normal, arg1.completely-normal]
  - [~arg1.compact, ~arg1.functionally-hausdorff, ~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.EvaluationSpan.embedding
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.EvaluationSpan.tight_seed, fun _ _ _ ↦ (TopologyByExample.EvaluationSpan.embedding (X := X)).isInducing.completelyNormalSpace, fun _ _ _ ↦ (TopologyByExample.EvaluationSpan.embedding (X := X)).isInducing.perfectlyNormalSpace⟩"
---
## Statement

A compact functionally Hausdorff space $X$ embeds as a closed subspace of
its [evaluation span](../operators/evaluation-span.md). In particular countable tightness, complete normality
and perfect normality pass from the span to $X$.

## Proof

Evaluation is continuous in each coordinate and distinguishes any two
points by functional Hausdorffness. A continuous injection of a compact
space into a Hausdorff space is a closed embedding. $\blacksquare$
