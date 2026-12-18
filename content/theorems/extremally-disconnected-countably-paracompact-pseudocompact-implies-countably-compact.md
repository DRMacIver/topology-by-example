---
name: Countably paracompact pseudocompact extremally disconnected spaces are countably compact
kind: implication
hypotheses: [extremally-disconnected, countably-paracompact, pseudocompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompact_of_extremallyDisconnected_countablyParacompact_pseudocompact
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md),
[countably paracompact](../properties/countably-paracompact.md),
[pseudocompact](../properties/pseudocompact.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose a countable open cover $U_0,U_1,\ldots$ has no finite
subcover. Then the sets
$$
F_n=X\setminus\bigcup_{i\le n}U_i
$$
are decreasing nonempty closed sets with empty intersection.
By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
there are decreasing open sets $G_n\supseteq F_n$ whose closures
have empty intersection.

Each $\overline{G_n}$ is clopen by extremal disconnectedness.
Consequently the real-valued function sending $x$ to the least
$n$ with $x\notin\overline{G_n}$ is locally constant, hence continuous.
It exceeds $n$ throughout $F_n$ and is therefore unbounded,
contradicting pseudocompactness. $\blacksquare$
