---
name: Compact T₀ Toronto spaces failing T₁ are Noetherian
kind: implication
hypotheses: [t0, toronto, ~t1, compact]
conclusion: noetherian
status: lean
lean: TopologyByExample.TorontoOrder.noetherian_of_compact
---
## Statement

Every [compact](../properties/compact.md) [T₀](../properties/t0.md)
[Toronto space](../properties/toronto.md) failing [T₁](../properties/t1.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Finite spaces are Noetherian. For an infinite space apply the
[order classification](toronto-order-classification.md). On an
infinite initial ordinal the lower set topology fails compactness,
since the sets $[0,\alpha]$ form an open cover with no finite subcover.
Thus the open sets are all upper sets. Every nonempty subspace has
a least point, and any relatively open set containing that point
covers the whole subspace. Hence every subspace is compact. $\blacksquare$
