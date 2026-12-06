---
name: Countable powers of nontrivial spaces have a nontrivial convergent sequence
kind: transfer
operator: countable-power
clauses:
  - [result.has-nontrivial-convergent-sequence]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.CompactHausdorff.countablePower_hasNontrivialConvergentSequence
lean_proof: "TopologyByExample.CompactHausdorff.countablePower_hasNontrivialConvergentSequence"
---
## Statement

For every space $X$ with at least two points, its [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Pick two distinct points $a, b \in X$. The sequences $x_n \in X^{\mathbb{N}}$ taking value $a$ on the first $n$ coordinates and $b$ thereafter are pairwise distinct and converge pointwise to the constant sequence $(a, a, \dots)$. $\blacksquare$
