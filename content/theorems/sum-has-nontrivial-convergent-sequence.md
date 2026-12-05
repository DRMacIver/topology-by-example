---
name: A disjoint sum has a nontrivial convergent sequence iff at least one summand does
kind: transfer
operator: sum
clauses:
  - [~arg1.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~arg2.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~result.has-nontrivial-convergent-sequence, arg1.has-nontrivial-convergent-sequence, arg2.has-nontrivial-convergent-sequence]
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff
lean_proof: "⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_sum_iff.1 h⟩"
---
## Statement

$X \sqcup Y$ [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
if and only if at least one of $X$ or $Y$ does.

## Proof

An injective convergent sequence in either summand remains injective and convergent in $X \sqcup Y$.
Conversely, if $(z_n)$ is an injective sequence in $X \sqcup Y$ converging to a point $z$, then
whichever open summand contains $z$ must contain a tail of $(z_n)$, yielding an injective
convergent sequence in that summand. $\blacksquare$
