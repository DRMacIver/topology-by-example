---
name: The continuum bound on weight for a point-countable base
kind: implication
hypotheses: [point-countable-base, density-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.HasPointCountableBase.weightAtMostContinuum
---
## Statement

If a space has a [point-countable base](../properties/point-countable-base.md)
and [density at most the continuum](../properties/density-at-most-c.md),
then its [weight is at most the continuum](../properties/weight-at-most-c.md).

## Proof

A point-countable base gives the
[inequality between weight and density](point-countable-base-weight-bound.md).
Applying it to the given density bound yields the assertion. $\blacksquare$
