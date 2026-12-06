---
name: A product of nonempty spaces has a nontrivial convergent sequence iff at least one factor does
kind: transfer
operator: product
clauses:
  - [~arg1.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~arg2.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
  - [~result.has-nontrivial-convergent-sequence, arg1.has-nontrivial-convergent-sequence, arg2.has-nontrivial-convergent-sequence]
conditions: [arg1.nonempty, arg2.nonempty]
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff
lean_proof: "⟨fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.hasNontrivialConvergentSequence_prod_iff.1 h⟩"
---
## Statement

When $X$ and $Y$ are nonempty, $X \times Y$
[has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) if and
only if at least one of $X$ or $Y$ does.

## Proof

Fixing a point in the other factor embeds an injective convergent sequence from $X$ or $Y$ into
$X \times Y$. Conversely, let $(x_n, y_n) \to (x, y)$ be an injective convergent sequence in
$X \times Y$. If the set $\{x_n : n \in \mathbb{N}\}$ is infinite, we inductively pass to a
subsequence with pairwise distinct first coordinates, which converges to $x$ in $X$. Otherwise some
value $x_0$ occurs as $x_n$ for infinitely many $n$; restricting to those indices forces the second
coordinates to be pairwise distinct and converge to $y$ in $Y$. $\blacksquare$
