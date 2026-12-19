---
name: Point stabilizers in disconnected spaces with finitely many orbits
kind: implication
hypotheses: [finitely-many-orbits, ~connected, ~has-isolated-point]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_finitelyManyOrbits
---
## Statement

A [disconnected](../properties/connected.md) space with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
and [no isolated points](../properties/has-isolated-point.md) has
[nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

If a point has trivial stabilizer, take a nonempty clopen set missing it.
This set [meets each orbit at most once](trivial-stabilizer-clopen-orbit-intersection.md),
so is finite. Choose a minimal nonempty open subset of it.
Every open set meeting this subset contains it by minimality. Thus any
two of its points are topologically indistinguishable and swapping them
is a homeomorphism. They lie in one orbit, so the minimal open set is a
singleton, contradicting the absence of isolated points. $\blacksquare$
