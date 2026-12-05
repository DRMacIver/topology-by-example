---
name: Infinite sequentially compact spaces have a nontrivial convergent sequence
kind: implication
hypotheses:
- sequentially-compact
- ~finite
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence
---
## Statement

Every infinite [sequentially compact](../properties/sequentially-compact.md) space [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose an injective sequence in the infinite space $X$. By sequential compactness it has a convergent subsequence, which remains injective. $\blacksquare$
