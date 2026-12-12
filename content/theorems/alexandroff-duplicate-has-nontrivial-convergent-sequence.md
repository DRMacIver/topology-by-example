---
name: Nontrivial convergent sequences and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.AlexandroffDuplicate.hasNontrivialConvergentSequence_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
if and only if $X$ has a nontrivial convergent sequence.

## Proof

The inner embedding carries injective convergent sequences to injective convergent
sequences. Conversely, an injective convergent sequence in $D(X)$ has an infinite
subsequence in one layer. The projection is injective on that layer, so the projected
subsequence is injective and converges in $X$. $\blacksquare$
