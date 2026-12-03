---
name: Spaces with at most one point are biconnected
kind: implication
hypotheses: [subsingleton]
conclusion: biconnected
status: lean
lean: instance
---
## Statement

Every space with [at most one point](../properties/subsingleton.md) is
[biconnected](../properties/biconnected.md).

## Proof

A space with at most one point is not the union of two disjoint nonempty open
sets, so it is connected. Since every subset has at most one point, the space
cannot be partitioned into two connected subsets each containing at least two
points. $\blacksquare$
