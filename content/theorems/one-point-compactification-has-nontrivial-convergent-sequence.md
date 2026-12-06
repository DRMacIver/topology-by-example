---
name: One-point compactification preserves nontrivial convergent sequences
kind: transfer
operator: one-point-compactification
rule: all-implies
property: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_hasNontrivialConvergentSequence_of_arg
---
## Statement

If $X$ [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md), then so does its [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$.

## Proof

The canonical embedding $X \hookrightarrow \alpha(X)$ preserves nontrivial convergent sequences. $\blacksquare$
