---
name: Recognising the circle by an infinite fundamental group
kind: characterisation
hypotheses: [locally-orderable, unique-sequential-limits, connected, ~finite-fundamental-group]
spaces: [circle]
status: lean
lean: TopologyByExample.OrderedRecognition.circle
---
## Statement

A [connected](../properties/connected.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [infinite fundamental group](../properties/finite-fundamental-group.md)
at some point is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

At any point with nontrivial fundamental group the
[path component is a clopen circle](locally-orderable-unique-sequential-limits-implies-abelian-fundamental-group.md).
By connectedness this component is the whole space. $\blacksquare$
