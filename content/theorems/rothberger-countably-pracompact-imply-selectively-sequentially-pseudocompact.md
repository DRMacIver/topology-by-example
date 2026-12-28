---
name: Countably pracompact Rothberger spaces are selectively sequentially pseudocompact
kind: implication
hypotheses: [rothberger, countably-pracompact]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CoverGames.rothberger_pracompact
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
[Rothberger space](../properties/rothberger.md) is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, choose $x_n\in U_n$ from a fixed
dense set witnessing countable pracompactness. Every subsequence
of $(x_n)$ has a cluster point, so
[some subsequence converges](rothberger-clustering-subsequences.md).
$\blacksquare$
