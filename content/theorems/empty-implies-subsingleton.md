---
name: Empty spaces have at most one point
kind: implication
hypotheses: [empty-space-property]
conclusion: subsingleton
status: lean
lean: instance
cross_ids:
  pi-base: [T000295]
---
## Statement

Every [empty](../properties/empty-space-property.md) space has
[at most one point](../properties/subsingleton.md).

## Proof

An empty space has no points, so in particular it has no pair of distinct
points. $\blacksquare$
