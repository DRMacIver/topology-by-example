---
name: First-countable locally connected T1 biconnected spaces have at most one point
kind: implication
hypotheses: [first-countable, locally-connected, t1, biconnected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected
---
## Statement

Every [first-countable](../properties/first-countable.md), [locally connected](../properties/locally-connected.md), [$](../properties/t1.md), [biconnected](../properties/biconnected.md) space has [at most one point](../properties/subsingleton.md).

## Proof

Suppose for contradiction that $ has at least two points. Any two disjoint nonempty open sets would yield a partition of $ into two disjoint nondegenerate connected subsets via the connected component of the complement of a connected open neighbourhood, contradicting biconnectedness; hence $ is hyperconnected. Choosing a nonempty open set $ of minimal cardinality $\kappa \ge \aleph_0$, first-countability gives a family of $\kappa$ nonempty open subsets of $ forming a $\pi569Xbase for $. Transfinite recursion of length $\kappa$ selects two disjoint dense subsets of $, which are both connected by hyperconnectedness and nondegenerate, contradicting biconnectedness. $\blacksquare$
