---
name: Countable tightness of Knaster–Kuratowski bouquets
kind: transfer
operator: knaster-bouquet
clauses: [[~arg1.countable-tightness, result.countable-tightness]]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.tight
lean_proof: "fun h ↦ TopologyByExample.KnasterDowkerBouquet.tight"
---
## Statement

The [Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) over a
space of [countable tightness](../properties/countable-tightness.md)
has countable tightness.

## Proof

The apex and the points in the open petals have countable neighbourhood
bases. Suppose that a base point $x$ lies in the closure of $S$.
For each positive integer $n$, project the points of $S$ within distance
$1/n$ of their feet onto the base, including the points of $S$ on the base.
The projected set has $x$ in its closure by the definition of the collars.

Choose a countable subset of each projection still having $x$ in its closure
and lift each chosen point to one point of $S$ that projected to it at that
stage. The resulting countable set meets every collar at $x$, by taking
$1/n$ smaller than the width of the collar. $\blacksquare$
