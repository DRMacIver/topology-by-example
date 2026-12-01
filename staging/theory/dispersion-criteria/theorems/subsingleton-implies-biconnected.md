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

Such a space is connected, since it has no separation into two nonempty open
sets. Every part of every partition has at most one point. $\blacksquare$
