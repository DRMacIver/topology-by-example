---
name: A weakly Lindelöf feebly compact space cannot consist of cut points
kind: implication
hypotheses: [weakly-lindelof, feebly-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_feeblyCompact
---
## Statement

No [weakly Lindelöf](../properties/weakly-lindelof.md)
[feebly compact](../properties/feebly-compact.md) space is
a [cut-point space](../properties/cut-point-space.md).

## Proof

Otherwise take the [nested closed sets](weakly-lindelof-cut-point-nested-sequence.md)
$F_n$ with nonempty interiors and empty intersection.
By feeble compactness some point has every neighbourhood meeting
infinitely many of the interiors. But the point misses some $F_n$,
and its open complement misses every later interior. $\blacksquare$
