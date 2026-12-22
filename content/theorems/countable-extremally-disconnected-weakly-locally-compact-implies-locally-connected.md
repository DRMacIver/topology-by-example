---
name: Countable extremally disconnected spaces with compact neighbourhoods are locally connected
kind: implication
hypotheses: [countable, extremally-disconnected, weakly-locally-compact]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_countable_extremallyDisconnected_weaklyLocallyCompact
---
## Statement

Every [countable](../properties/countable.md) [extremally disconnected](../properties/extremally-disconnected.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

Fix $x$ and a compact neighbourhood $K$ of $x$. Suppose some neighbourhood
of $x$ contains no connected open neighbourhood of $x$. Start with an open
neighbourhood inside both it and $K$. Split this open set into two disjoint
nonempty open sets, retain the one containing $x$ and repeat. The discarded
pieces are pairwise disjoint nonempty open sets inside $K$.

Choose one point from each piece. Since $K$ is
[sequentially compact](compact-countable-implies-sequentially-compact.md),
a subsequence converges. The unions of the pieces corresponding to the
even and odd terms of this subsequence are disjoint open sets whose
closures both contain the limit. This contradicts extreme disconnectedness,
since the closure of either open set is open and misses the other.
$\blacksquare$
