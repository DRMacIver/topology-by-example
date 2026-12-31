---
name: 'First countability in locally ccc generalized ordered spaces'
kind: implication
hypotheses: [go-space, locally-ccc]
conclusion: first-countable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.first_of_locallyCCC
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[generalized ordered space](../properties/go-space.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix $x$ and take a neighbourhood $U$ satisfying the countable chain
condition. Its interior $V$ still satisfies that condition, since
disjoint open sets in $V$ are disjoint open sets in $U$. Intersecting
convex neighbourhoods with $V$ makes it a generalized ordered space.
It is therefore
[first countable](go-space-countable-chain-condition-implies-first-countable.md).
A countable base at $x$ in $V$ works in the whole space because $V$
is open. $\blacksquare$
