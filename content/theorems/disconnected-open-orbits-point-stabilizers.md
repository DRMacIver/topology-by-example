---
name: Point stabilizers in disconnected spaces with open orbits
kind: implication
hypotheses: [open-orbits, ~connected, ~has-isolated-point]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_openOrbits
---
## Statement

A [disconnected](../properties/connected.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
and [no isolated points](../properties/has-isolated-point.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Suppose a point has trivial stabilizer. Take a nonempty clopen set
missing it and intersect this set with the orbit of any of its points.
The intersection is open and is a
[singleton](trivial-stabilizer-clopen-orbit-intersection.md),
a contradiction. $\blacksquare$
