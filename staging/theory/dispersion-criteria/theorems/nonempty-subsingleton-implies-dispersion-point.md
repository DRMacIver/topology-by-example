---
name: The unique point of a one-point space is a dispersion point
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: has-dispersion-point
status: lean
lean: instance
---
## Statement

A nonempty space with [at most one point](../properties/subsingleton.md) has
a [dispersion point](../properties/has-dispersion-point.md).

## Proof

The space is connected. Removing its unique point leaves the empty space,
whose every connected subset has at most one point. $\blacksquare$
