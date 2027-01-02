---
name: 'Partial lifts from Euler characteristic zero in spaces with unique sequential limits and a countable dispersion set'
kind: implication
hypotheses: [unique-sequential-limits, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.CurveRank.Reduction.lifts_of_euler
lean_proof: >-
  TopologyByExample.CurveRank.Reduction.lifts_of_euler
    (TopologyByExample.CurveRank.Test.reduction TopologyByExample.CurveRank.of_dispersion)
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then its fundamental groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

The first rational homology group is finite-dimensional by the
definition of Euler characteristic zero.
The [circle criterion](curve-free-fundamental-groups.md)
therefore gives free fundamental groups.
A free group admits a section of the canonical projection from
the free group on its elements. Choose a preimage of each basis
element and extend by freeness. This gives partial lifts on all finite
multiplication tables. $\blacksquare$
