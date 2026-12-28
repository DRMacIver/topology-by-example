---
name: Countably compact Rothberger spaces are sequentially compact
kind: implication
hypotheses: [rothberger, countably-compact]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CoverGames.rothberger_seqCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Rothberger space](../properties/rothberger.md) is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Every subsequence of any given sequence has a cluster point by countable
compactness. Hence [some subsequence converges](rothberger-clustering-subsequences.md).
$\blacksquare$
