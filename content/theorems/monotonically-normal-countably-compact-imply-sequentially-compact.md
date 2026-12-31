---
name: 'Countably compact monotonically normal spaces are sequentially compact'
kind: implication
hypotheses: [monotonically-normal, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.AlphaMonotone.seqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[monotonically normal](../properties/monotonically-normal.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

The closure of the range of a sequence is separable and countably
compact. Its inclusion into the original space makes it
[compact and first countable](monotone-normality-separable-countably-compact-injection.md).
In this closure the sequence has a cluster point by compactness.
A decreasing local base there gives a convergent subsequence by
taking successively later terms in the corresponding neighbourhoods.
$\blacksquare$
