---
name: Spaces with at most one point are indiscrete
kind: implication
hypotheses: [subsingleton]
conclusion: indiscrete
status: lean
lean: instance
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

A space $X$ with at most one point has no subsets other than $\emptyset$ and
$X$, so these are its only open sets. $\blacksquare$
