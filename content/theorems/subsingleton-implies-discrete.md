---
name: Spaces with at most one point are discrete
kind: implication
hypotheses: [subsingleton]
conclusion: discrete
status: lean
lean: instance
---
## Statement

Every space that [has at most one point](../properties/subsingleton.md) is
[discrete](../properties/discrete.md).

## Proof

A subset of a space $X$ with at most one point is $\emptyset$ or $X$, and both
are open. $\blacksquare$
