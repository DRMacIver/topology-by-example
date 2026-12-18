---
name: Countable extremally disconnected pseudocompact spaces are locally connected
kind: implication
hypotheses: [countable, extremally-disconnected, pseudocompact]
conclusion: locally-connected
status: lean
lean: TopologyByExample.countable_extremallyDisconnected_pseudocompact_locallyConnected
---
## Statement

Every [countable](../properties/countable.md) [extremally disconnected](../properties/extremally-disconnected.md)
[pseudocompact](../properties/pseudocompact.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

In a pseudocompact space every decreasing sequence of nonempty clopen
sets has nonempty intersection. Otherwise the first index at which
a point leaves the sequence defines an unbounded real function. Its
fibres are open, so it is continuous.

Suppose there is a sequence of pairwise disjoint nonempty open sets.
The unions of its even and odd terms have disjoint closures, since
each closure is open and misses the opposite union. Keep a closure
missing the first point of an enumeration of the space, together with
the corresponding subsequence. Repeat inside that clopen set, avoiding
the next point at each step. This gives a decreasing sequence of
nonempty clopen sets with empty intersection, a contradiction.

If some neighbourhood of a point contained no connected open neighbourhood
of it, start with an open neighbourhood inside it. Repeatedly split the
current open set into two disjoint nonempty open sets and keep the one
containing the point. The discarded pieces would form just such a
sequence. $\blacksquare$
