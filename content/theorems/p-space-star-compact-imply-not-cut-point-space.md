---
name: A star-compact P-space cannot consist of cut points
kind: implication
hypotheses: [p-space, star-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_starCompact_pSpace
---
## Statement

No [star-compact](../properties/star-compact.md)
[$P$-space](../properties/p-space.md) is a
[cut-point space](../properties/cut-point-space.md).

## Proof

In the [chain of closed sides](cut-point-space-disjoint-bands.md),
a strictly decreasing sequence has
[empty intersection](p-space-cut-point-nested-sequence.md)
by the $P$-space property and connectedness. This contradicts the
[common lower bound](nested-closed-sets-star-compact-countable-bound.md)
given by star-compactness. $\blacksquare$
