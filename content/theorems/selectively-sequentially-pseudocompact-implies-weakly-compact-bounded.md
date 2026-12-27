---
name: 'Convergent selections give weak compact-boundedness'
kind: implication
hypotheses: [selectively-sequentially-pseudocompact]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.of_selectivelySequentiallyPseudocompact
---
## Statement

Every [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
space is [weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Choose points from the given nonempty open sets with a convergent
subsequence. The range of this subsequence together with its limit
is compact and meets infinitely many terms of the original sequence. $\blacksquare$
