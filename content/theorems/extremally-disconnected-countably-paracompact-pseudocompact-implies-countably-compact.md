---
name: Extremally disconnected countably paracompact pseudocompact spaces are countably compact
kind: implication
hypotheses: [extremally-disconnected, countably-paracompact, pseudocompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompact_of_extremallyDisconnected_countablyParacompact_pseudocompact
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md),
[countably paracompact](../properties/countably-paracompact.md),
[pseudocompact](../properties/pseudocompact.md) space is [countably compact](../properties/countably-compact.md).

## Proof

Given an open cover $(U_n)_{n\in\mathbb N}$ with no finite subcover, let
$F_n=X\setminus\bigcup_{i<n}U_i$. These nonempty closed sets decrease to
the empty set. By the [decreasing closed-set theorem](countably-paracompact-decreasing-closed-sets.md)
there are decreasing open sets $G_n\supseteq F_n$ whose closures have empty intersection.

Each $\overline{G_n}$ is clopen by extremal disconnectedness. The function
$h(x)=\sum_n n\,\mathbf 1_{\overline{G_n}}(x)$ is continuous since every point
lies outside some $\overline{G_m}$ and the sum is finite on the complement
of that set. But $h\ge n$ on the nonempty set $F_n$ for each $n$, contradicting
pseudocompactness. $\blacksquare$
