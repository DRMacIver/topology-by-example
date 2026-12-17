---
value: true
status: lean
lean: TopologyByExample.SlalomChain.seqCompactSpace
---
Pass to a subsequence converging on the countably many membership bits.
By [compactness](compact.md) its cluster set is nonempty. All cluster
points have the same membership bits. As in the
[cardinality argument](cardinality-at-most-c.md), each is specified by
its first eligible negative test, or by the absence of such a test.

If there is such a test at any cluster point, take the earliest one
occurring among all cluster points. Requiring that test to be negative
gives a clopen set containing exactly one cluster point. Otherwise the
cluster set is already a singleton and we use the whole space.
Pass to a further subsequence inside this clopen set. It converges to
that point, since infinitely many terms outside some neighbourhood would
give a different cluster point by compactness. $\blacksquare$
