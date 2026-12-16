---
name: 'Strong zero-dimensionality passes to retracts'
kind: general
concerns: {properties: [strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.StronglyZeroDimensionalSpace.of_retract
---
## Statement

A retract of a [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
space is strongly zero-dimensional.

## Proof

Pull two disjoint zero sets back along the retraction. They remain
disjoint zero sets, since the defining real-valued functions can be
composed with the retraction. Pull a clopen separator back along the
section to obtain a clopen separator of the original pair. $\blacksquare$
