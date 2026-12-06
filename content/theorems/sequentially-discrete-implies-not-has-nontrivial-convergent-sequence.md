---
name: Sequentially discrete spaces have no nontrivial convergent sequence
kind: implication
hypotheses:
- sequentially-discrete
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
---
## Statement

No [sequentially discrete](../properties/sequentially-discrete.md) space [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

In a sequentially discrete space every convergent sequence is eventually constant and hence not injective. $\blacksquare$
