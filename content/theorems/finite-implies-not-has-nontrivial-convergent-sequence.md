---
name: Finite spaces have no nontrivial convergent sequence
kind: implication
hypotheses:
- finite
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence
---
## Statement

No [finite](../properties/finite.md) space [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

A finite set admits no injective map from $\mathbb{N}$. $\blacksquare$
