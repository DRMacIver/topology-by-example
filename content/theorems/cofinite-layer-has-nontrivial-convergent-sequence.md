---
name: 'Nontrivial convergence in a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.CofiniteLayer.hasNontrivialConvergentSequence
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md) has a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose a sequence of distinct points from the added layer. Each
neighbourhood of any fixed added point contains all but finitely many
terms, so the sequence converges to that point. $\blacksquare$
