---
name: 'A point-countable base on a separable space'
kind: implication
hypotheses: [point-countable-base, separable]
conclusion: second-countable
status: lean
lean: TopologyByExample.HasPointCountableBase.secondCountable
---
## Statement

A [separable](../properties/separable.md) space with a
[point-countable base](../properties/point-countable-base.md)
is [second countable](../properties/second-countable.md).

## Proof

Each nonempty member of the base contains a point of a fixed
countable dense set. Counting the basic open sets through those
points gives a countable base, as in the
[weight bound](point-countable-base-weight-bound.md). $\blacksquare$
