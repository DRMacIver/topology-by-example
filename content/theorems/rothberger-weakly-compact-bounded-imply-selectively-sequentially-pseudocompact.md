---
name: Weakly compact-bounded Rothberger spaces are selectively sequentially pseudocompact
kind: implication
hypotheses: [rothberger, weakly-compact-bounded]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CoverGames.rothberger_weaklyCompactBounded
---
## Statement

Every [weakly compact-bounded](../properties/weakly-compact-bounded.md)
[Rothberger space](../properties/rothberger.md) is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, choose a compact set $K$ meeting
infinitely many of them. Take $x_n\in U_n\cap K$ for those indices
and choose $x_n\in U_n$ arbitrarily elsewhere. Restrict the sequence
to the chosen indices in $K$. Every further subsequence has a
cluster point by compactness, so
[some subsequence converges](rothberger-clustering-subsequences.md).
$\blacksquare$
