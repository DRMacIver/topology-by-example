---
name: Recognising the circle by nonzero first homology
kind: characterisation
hypotheses: [locally-orderable, unique-sequential-limits, connected, ~trivial-first-homology]
spaces: [circle]
status: lean
lean: TopologyByExample.OrderedRecognition.circleOfHomology
---
## Statement

A [connected](../properties/connected.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [nonzero first integral homology](../properties/trivial-first-homology.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Local orderability gives
[torsion-free fundamental groups](locally-orderable-implies-torsion-free-fundamental-group.md).
If all were finite then the
[first homology would vanish](finite-fundamental-group-torsion-free-fundamental-group-implies-trivial-first-homology.md).
Thus some fundamental group is infinite, which
[characterises the circle](locally-orderable-infinite-fundamental-group-circle-characterisation.md)
under the given hypotheses. $\blacksquare$
