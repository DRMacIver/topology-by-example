---
name: A feebly compact P-space cannot consist of cut points
kind: implication
hypotheses: [p-space, feebly-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_feeblyCompact_pSpace
---
## Statement

No [feebly compact](../properties/feebly-compact.md)
[$P$-space](../properties/p-space.md) is a
[cut-point space](../properties/cut-point-space.md).

## Proof

Otherwise take the [nested closed sets](p-space-cut-point-nested-sequence.md)
$F_n$. By feeble compactness some point has every neighbourhood meeting
infinitely many of their interiors. But that point misses some $F_n$,
whose open complement misses all later interiors. $\blacksquare$
