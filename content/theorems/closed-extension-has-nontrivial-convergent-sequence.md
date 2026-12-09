---
name: A closed extension preserves having a nontrivial convergent sequence
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.has-nontrivial-convergent-sequence, result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.closedExtension_hasNontrivialConvergentSequence
---
## Statement

If $X$ [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md), then so does its closed extension $X^*$.

## Proof

The canonical inclusion $X \hookrightarrow X^*$ is a topological embedding, so the image of an injective convergent sequence in $X$ is an injective convergent sequence in $X^*$. $\blacksquare$
