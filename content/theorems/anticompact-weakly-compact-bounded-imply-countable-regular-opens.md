---
name: 'Finite cellularity from anticompactness and weak compact-boundedness'
kind: implication
hypotheses: [anticompact, weakly-compact-bounded]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.regularOpens
---
## Statement

Every [anticompact](../properties/anticompact.md)
[weakly compact-bounded](../properties/weakly-compact-bounded.md) space
has [countably many regular open sets](../properties/countably-many-regular-open-sets.md).

## Proof

An infinite family of pairwise disjoint nonempty open sets would contain
a sequence of distinct members. No point could belong to infinitely many
of them, contradicting the [recurring point criterion](anticompact-weakly-compact-bounded-recurring-point.md).
Thus the [regular open algebra is finite](finite-regular-open-algebra.md). $\blacksquare$
