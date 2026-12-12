---
name: A nonempty space with a unique path class for each pair of points is simply connected
kind: implication
hypotheses: [unique-path-class, ~empty-space-property]
conclusion: simply-connected
status: lean
lean: TopologyByExample.simplyConnectedSpace_of_uniquePathClass
---
## Statement

A nonempty space with a [unique path class](../properties/unique-path-class.md)
for each pair of points is [simply connected](../properties/simply-connected.md).

## Proof

Existence of a path class gives path connectedness. Uniqueness means that
any two paths with the same endpoints are homotopic relative to them. Together
with nonemptiness these are the defining conditions for simple connectedness.
$\blacksquare$
