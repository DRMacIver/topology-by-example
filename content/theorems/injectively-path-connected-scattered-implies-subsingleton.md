---
name: Injectively path connected scattered spaces have at most one point
kind: implication
hypotheses: [injectively-path-connected, scattered]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace
---
## Statement

Every [injectively path connected](../properties/injectively-path-connected.md)
[scattered](../properties/scattered.md) space has at most one point.

## Proof

Suppose that two distinct points exist. An injective path between them is a
continuous injection from $[0,1]$ into the space. Since
[continuous injections pull back scatteredness](injective-continuous-scattered.md),
$[0,1]$ would be scattered. This contradicts the fact that $[0,1]$ has no
isolated points. $\blacksquare$
